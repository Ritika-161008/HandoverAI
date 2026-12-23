import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class HandoverEndpoint extends Endpoint {
  static const _priorities = {'high', 'medium', 'low'};
  static const _taskStatuses = {'pending', 'inProgress', 'completed'};
  static const _taskCategories = {
    'inventory',
    'equipment',
    'service',
    'prep',
    'cleaning',
    'admin',
  };

  @override
  bool get requireLogin => true;

  UuidValue _userId(Session session) =>
      UuidValue.withValidation(session.authenticated!.userIdentifier);

  void _validatePriority(String priority) {
    if (!_priorities.contains(priority)) {
      throw ArgumentError.value(priority, 'priority', 'Invalid priority.');
    }
  }

  void _validateTaskInput(HandoverTaskInput input) {
    _validatePriority(input.priority);
    if (!_taskStatuses.contains(input.status)) {
      throw ArgumentError.value(input.status, 'status', 'Invalid task status.');
    }
    if (!_taskCategories.contains(input.category)) {
      throw ArgumentError.value(
        input.category,
        'category',
        'Invalid task category.',
      );
    }
  }

  /// Saves an approved handover to the database.
  Future<Handover> createHandover(
    Session session,
    String title,
    String shiftName,
    String sourceText,
    String summary,
  ) async {
    final now = DateTime.now();
    final userId = _userId(session);
    return Handover.db.insertRow(
      session,
      Handover(
        title: title,
        employeeName: title,
        shiftName: shiftName,
        handoverDate: now,
        sourceText: sourceText,
        summary: summary,
        completedItemsJson: '[]',
        risksJson: '[]',
        nextShiftInstructionsJson: '[]',
        priority: 'medium',
        status: 'approved',
        createdAt: now,
        approvedAt: now,
        authUserId: userId,
      ),
    );
  }

  /// Saves a report and its extracted tasks and risks as one database change.
  Future<HandoverRecord> approveHandover(
    Session session,
    HandoverSubmission submission,
  ) async {
    _validatePriority(submission.priority);
    for (final task in submission.tasks) {
      _validateTaskInput(task);
    }
    for (final risk in submission.risks) {
      _validatePriority(risk.severity);
    }

    final now = DateTime.now();
    final userId = _userId(session);
    final encodedCompletedItems = jsonEncode(submission.completedItems);
    final encodedRisks = jsonEncode(
      submission.risks.map((risk) => risk.description).toList(),
    );
    final encodedInstructions = jsonEncode(
      submission.nextShiftInstructions,
    );

    return session.db.transaction((transaction) async {
      final handover = await Handover.db.insertRow(
        session,
        Handover(
          title: submission.employeeName,
          employeeName: submission.employeeName,
          shiftName: submission.shiftName,
          handoverDate: submission.handoverDate,
          sourceText: submission.sourceText,
          summary: submission.summary,
          completedItemsJson: encodedCompletedItems,
          risksJson: encodedRisks,
          nextShiftInstructionsJson: encodedInstructions,
          priority: submission.priority,
          status: 'approved',
          createdAt: now,
          approvedAt: now,
          authUserId: userId,
        ),
        transaction: transaction,
      );

      final handoverId = handover.id!;
      final savedTasks = <HandoverTask>[];
      for (final task in submission.tasks) {
        savedTasks.add(
          await HandoverTask.db.insertRow(
            session,
            HandoverTask(
              handoverId: handoverId,
              title: task.title,
              description: task.description,
              priority: task.priority,
              status: task.status,
              category: task.category,
              sourceQuote: task.sourceQuote,
              assignedTo: null,
              dueAt: null,
              createdAt: now,
              authUserId: userId,
            ),
            transaction: transaction,
          ),
        );
      }

      final savedRisks = <HandoverRisk>[];
      for (final risk in submission.risks) {
        savedRisks.add(
          await HandoverRisk.db.insertRow(
            session,
            HandoverRisk(
              handoverId: handoverId,
              description: risk.description,
              severity: risk.severity,
              sourceQuote: risk.sourceQuote,
              status: 'open',
              createdAt: now,
              authUserId: userId,
            ),
            transaction: transaction,
          ),
        );
      }

      return HandoverRecord(
        handover: handover,
        tasks: savedTasks,
        risks: savedRisks,
      );
    });
  }

  /// Retrieves all handovers belonging to the current user.
  Future<List<Handover>> getHandovers(Session session) async {
    final userId = _userId(session);
    return Handover.db.find(
      session,
      where: (t) => t.authUserId.equals(userId),
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  /// Retrieves handovers with their associated tasks and risks.
  Future<List<HandoverRecord>> getHandoverRecords(Session session) async {
    final userId = _userId(session);
    final handovers = await Handover.db.find(
      session,
      where: (t) => t.authUserId.equals(userId),
      orderBy: (t) => t.createdAt.desc(),
    );
    final handoverIds = handovers.map((handover) => handover.id!).toSet();
    if (handoverIds.isEmpty) return [];

    final tasks = await HandoverTask.db.find(
      session,
      where: (t) =>
          t.authUserId.equals(userId) & t.handoverId.inSet(handoverIds),
      orderBy: (t) => t.createdAt.desc(),
    );
    final risks = await HandoverRisk.db.find(
      session,
      where: (t) =>
          t.authUserId.equals(userId) & t.handoverId.inSet(handoverIds),
      orderBy: (t) => t.createdAt.desc(),
    );

    return handovers
        .map(
          (handover) => HandoverRecord(
            handover: handover,
            tasks: tasks
                .where((task) => task.handoverId == handover.id)
                .toList(growable: false),
            risks: risks
                .where((risk) => risk.handoverId == handover.id)
                .toList(growable: false),
          ),
        )
        .toList(growable: false);
  }

  /// Retrieves one handover belonging to the current user.
  Future<Handover?> getHandoverById(Session session, int id) async {
    final userId = _userId(session);
    return Handover.db.findFirstRow(
      session,
      where: (t) => t.id.equals(id) & t.authUserId.equals(userId),
    );
  }

  /// Lists all tasks belonging to the current user.
  Future<List<HandoverTask>> getTasks(Session session) async {
    final userId = _userId(session);
    return HandoverTask.db.find(
      session,
      where: (t) => t.authUserId.equals(userId),
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  /// Creates an unassigned task without inventing a handover or deadline.
  Future<HandoverTask> createTask(
    Session session,
    HandoverTaskInput input, {
    int? handoverId,
  }) async {
    _validateTaskInput(input);
    final userId = _userId(session);
    if (handoverId != null) {
      final handover = await Handover.db.findById(session, handoverId);
      if (handover == null || handover.authUserId != userId) {
        throw StateError('Handover not found.');
      }
    }

    return HandoverTask.db.insertRow(
      session,
      HandoverTask(
        handoverId: handoverId,
        title: input.title,
        description: input.description,
        priority: input.priority,
        status: input.status,
        category: input.category,
        sourceQuote: input.sourceQuote,
        assignedTo: null,
        dueAt: null,
        createdAt: DateTime.now(),
        authUserId: userId,
      ),
    );
  }

  /// Changes a task status only when the task belongs to the current user.
  Future<HandoverTask> updateTaskStatus(
    Session session,
    int id,
    String status,
  ) async {
    if (!_taskStatuses.contains(status)) {
      throw ArgumentError.value(status, 'status', 'Invalid task status.');
    }

    final userId = _userId(session);
    final task = await HandoverTask.db.findFirstRow(
      session,
      where: (t) => t.id.equals(id) & t.authUserId.equals(userId),
    );
    if (task == null) throw StateError('Task not found.');

    task.status = status;
    return HandoverTask.db.updateRow(session, task);
  }

  /// Persists edits to a report while keeping its original source notes intact.
  Future<HandoverRecord> updateHandover(
    Session session,
    int id,
    String summary,
    List<String> completedItems,
    List<String> risks,
    List<String> nextShiftInstructions,
    String priority,
  ) async {
    _validatePriority(priority);
    final userId = _userId(session);
    return session.db.transaction((transaction) async {
      final handover = await Handover.db.findFirstRow(
        session,
        where: (t) => t.id.equals(id) & t.authUserId.equals(userId),
        transaction: transaction,
      );
      if (handover == null) throw StateError('Handover not found.');

      handover.summary = summary;
      handover.completedItemsJson = jsonEncode(completedItems);
      handover.risksJson = jsonEncode(risks);
      handover.nextShiftInstructionsJson = jsonEncode(nextShiftInstructions);
      handover.priority = priority;
      await Handover.db.updateRow(
        session,
        handover,
        transaction: transaction,
      );

      final existingRisks = await HandoverRisk.db.find(
        session,
        where: (t) => t.handoverId.equals(id) & t.authUserId.equals(userId),
        transaction: transaction,
      );
      final retainedRisks = <HandoverRisk>[];
      for (final description in risks) {
        final existingIndex = existingRisks.indexWhere(
          (risk) => risk.description == description,
        );
        if (existingIndex >= 0) {
          retainedRisks.add(existingRisks.removeAt(existingIndex));
        } else {
          retainedRisks.add(
            await HandoverRisk.db.insertRow(
              session,
              HandoverRisk(
                handoverId: id,
                description: description,
                severity: priority,
                sourceQuote: '',
                status: 'open',
                createdAt: DateTime.now(),
                authUserId: userId,
              ),
              transaction: transaction,
            ),
          );
        }
      }
      for (final risk in existingRisks) {
        await HandoverRisk.db.deleteRow(
          session,
          risk,
          transaction: transaction,
        );
      }

      final tasks = await HandoverTask.db.find(
        session,
        where: (t) => t.handoverId.equals(id) & t.authUserId.equals(userId),
        transaction: transaction,
      );
      return HandoverRecord(
        handover: handover,
        tasks: tasks,
        risks: retainedRisks,
      );
    });
  }
}
