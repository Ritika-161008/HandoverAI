import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:handover_ai_client/handover_ai_client.dart' as protocol;

import '../client.dart';
import '../models/handover_models.dart';

class HandoverStore extends ChangeNotifier {
  static const String restaurantName = 'The Daily Brew';

  final List<HandoverReport> _reports = [];
  final List<HandoverTask> _tasks = [];
  final Set<String> _savingReports = {};
  final Set<String> _updatingTasks = {};
  int _nextId = 1;
  bool _isLoading = false;
  String? _loadError;

  List<HandoverReport> get reports {
    final sorted = List<HandoverReport>.from(_reports)
      ..sort((a, b) => b.date.compareTo(a.date));
    return List.unmodifiable(sorted);
  }

  List<HandoverTask> get tasks => List.unmodifiable(_tasks);
  bool get isLoading => _isLoading;
  String? get loadError => _loadError;

  int get pendingTasksCount =>
      _tasks.where((task) => task.status != TaskStatus.completed).length;

  int get highPriorityPendingCount => _tasks
      .where(
        (task) =>
            task.status != TaskStatus.completed &&
            task.priority == TaskPriority.high,
      )
      .length;

  int get recentHandoversCount =>
      _reports.where((report) => !report.isLocalDraft).length;

  bool isSavingReport(String id) => _savingReports.contains(id);

  bool isUpdatingTask(String id) => _updatingTasks.contains(id);

  HandoverReport? reportById(String id) {
    for (final report in _reports) {
      if (report.id == id) return report;
    }
    return null;
  }

  List<HandoverTask> tasksForReport(String reportId) =>
      _tasks.where((task) => task.sourceReportId == reportId).toList();

  /// Clears all cached reports and tasks when the authenticated session ends.
  void clearSessionData() {
    _reports.clear();
    _tasks.clear();
    _savingReports.clear();
    _updatingTasks.clear();
    _isLoading = false;
    _loadError = null;
    notifyListeners();
  }

  Future<void> refreshFromServer() async {
    if (_isLoading) return;
    _isLoading = true;
    _loadError = null;
    notifyListeners();

    try {
      final records = await client.handover.getHandoverRecords();
      final savedTasks = await client.handover.getTasks();
      final reports = records.map(_reportFromRecord).toList();
      final reportIds = {
        for (final report in reports)
          if (report.serverId != null) report.serverId!: report.id,
      };
      final tasks = savedTasks.map((task) {
        final handoverId = task.handoverId;
        return HandoverTask(
          id: 'task-${task.id}',
          title: task.title,
          priority: _priorityFromName(task.priority),
          category: _categoryFromName(task.category),
          status: _statusFromName(task.status),
          sourceReportId: handoverId == null
              ? ''
              : reportIds[handoverId] ?? '$handoverId',
          sourceQuote: task.sourceQuote,
          assignedTo: task.assignedTo?.trim() ?? '',
          dueLabel: task.dueAt != null
              ? formatShortDate(task.dueAt!.toLocal())
              : '',
          serverId: task.id,
        );
      }).toList();

      final localDrafts = _reports
          .where((report) => report.isLocalDraft)
          .toList(growable: false);
      final draftIds = localDrafts.map((report) => report.id).toSet();
      final localDraftTasks = _tasks
          .where(
            (task) => draftIds.contains(task.sourceReportId),
          )
          .toList(growable: false);

      _reports
        ..clear()
        ..addAll(reports)
        ..addAll(localDrafts);
      _tasks
        ..clear()
        ..addAll(tasks)
        ..addAll(localDraftTasks);
    } catch (error) {
      _loadError = 'Could not load saved handovers and tasks: $error';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  HandoverReport _reportFromRecord(protocol.HandoverRecord record) {
    final handover = record.handover;
    final shiftParts = handover.shiftName.split('→');
    final outgoing = _shiftFromLabel(shiftParts.first.trim());
    final incoming = _shiftFromLabel(
      shiftParts.length > 1 ? shiftParts.last.trim() : shiftParts.first.trim(),
    );

    final riskQuotes = <String, String>{
      for (final risk in record.risks)
        if (risk.sourceQuote.trim().isNotEmpty)
          risk.description: risk.sourceQuote.trim(),
    };

    return HandoverReport(
      id: 'handover-${handover.id}',
      employeeName: handover.employeeName,
      outgoingShift: outgoing,
      incomingShift: incoming,
      date: handover.handoverDate,
      rawNotes: handover.sourceText,
      summary: handover.summary,
      completedItems: _decodeStringList(handover.completedItemsJson),
      risksAndNotes: _decodeStringList(handover.risksJson),
      riskSourceQuotes: riskQuotes,
      nextShiftInstructions: _decodeStringList(
        handover.nextShiftInstructionsJson,
      ),
      priority: _priorityFromName(handover.priority),
      status: _reportStatusFromName(handover.status),
      isLocalDraft: false,
      approvedAt: handover.approvedAt,
      serverId: handover.id,
    );
  }

  HandoverReport createReportFromNotes({
    required String employeeName,
    required ShiftType outgoingShift,
    required ShiftType incomingShift,
    required DateTime date,
    required String rawNotes,
  }) {
    final reportId = 'draft-${_nextId++}';
    final lines = rawNotes
        .split('\n')
        .map((source) {
          final text = source.replaceFirst(RegExp(r'^\s*[-•*]\s*'), '').trim();
          return (source: source, text: text);
        })
        .where((line) => line.text.isNotEmpty)
        .toList();

    final completed = <String>[];
    final pendingLines = <({String text, String source})>[];
    final risks = <({String text, String source})>[];
    final nextInstructions = <String>[];

    for (final line in lines) {
      final lower = line.text.toLowerCase();
      if (RegExp(
            r'^(done|completed|finished|resolved)\s*:',
            caseSensitive: false,
          ).hasMatch(line.text) ||
          RegExp(r'^\[x\]', caseSensitive: false).hasMatch(line.text) ||
          line.text.startsWith('✓')) {
        final item = _stripPrefix(line.text);
        if (item.isNotEmpty) completed.add(item);
      } else if (RegExp(
            r'^(risk|alert|urgent|warning|issue|problem)\s*:',
            caseSensitive: false,
          ).hasMatch(line.text) ||
          RegExp(
            r'\b(broken|leak|out of|low on|shortage|unavailable|damaged|unsafe|'
            r'overheating|not working|temperature warning)\b',
          ).hasMatch(lower)) {
        final item = _stripPrefix(line.text);
        if (item.isNotEmpty) {
          risks.add((text: item, source: line.source));
        }
      } else if (RegExp(
        r'^(next|incoming|tomorrow|remind|reminder|instruction)\s*:',
        caseSensitive: false,
      ).hasMatch(line.text)) {
        final instruction = _stripPrefix(line.text);
        if (instruction.isNotEmpty) nextInstructions.add(instruction);
      } else {
        final task = _stripPrefix(line.text);
        if (task.isNotEmpty) {
          pendingLines.add((text: task, source: line.source));
        }
      }
    }

    final reportPriority = risks.isNotEmpty
        ? TaskPriority.high
        : pendingLines.isNotEmpty
        ? TaskPriority.medium
        : TaskPriority.low;

    final cleanEmployeeName = employeeName.trim();
    final summaryActor = cleanEmployeeName.isEmpty
        ? 'the ${outgoingShift.label.toLowerCase()} shift'
        : "$cleanEmployeeName's ${outgoingShift.label.toLowerCase()} shift";

    final summary = lines.isEmpty
        ? 'No shift notes were entered.'
        : 'Organized ${lines.length} note${lines.length == 1 ? '' : 's'} from '
              '$summaryActor: ${completed.length} completed, '
              '${pendingLines.length} pending, and ${risks.length} flagged '
              '${risks.length == 1 ? 'note' : 'notes'}.';

    final riskQuotes = <String, String>{
      for (final risk in risks)
        if (risk.source.trim().isNotEmpty) risk.text: risk.source.trim(),
    };

    final report = HandoverReport(
      id: reportId,
      employeeName: cleanEmployeeName,
      outgoingShift: outgoingShift,
      incomingShift: incomingShift,
      date: date,
      rawNotes: rawNotes,
      summary: summary,
      completedItems: completed,
      risksAndNotes: risks.map((risk) => risk.text).toList(),
      riskSourceQuotes: riskQuotes,
      nextShiftInstructions: nextInstructions,
      priority: reportPriority,
      status: ReportStatus.draft,
      isLocalDraft: true,
    );

    _reports.insert(0, report);
    for (final item in pendingLines) {
      _tasks.insert(
        0,
        HandoverTask(
          id: 'task-draft-${_nextId++}',
          title: item.text,
          priority: _inferPriority(item.text),
          category: _inferCategory(item.text),
          status: TaskStatus.pending,
          sourceReportId: reportId,
          sourceQuote: item.source,
        ),
      );
    }

    notifyListeners();
    return report;
  }

  Future<void> updateReport({
    required String id,
    required String summary,
    required List<String> completedItems,
    required List<String> risksAndNotes,
    required List<String> nextShiftInstructions,
    required TaskPriority priority,
  }) async {
    if (_savingReports.contains(id)) return;
    final index = _reports.indexWhere((report) => report.id == id);
    if (index == -1) throw StateError('Handover report not found.');

    final report = _reports[index];
    final cleanedCompleted = _cleanLines(completedItems);
    final cleanedRisks = _cleanLines(risksAndNotes);
    final cleanedInstructions = _cleanLines(nextShiftInstructions);
    final cleanSummary = summary.trim();

    _savingReports.add(id);
    notifyListeners();
    try {
      if (report.serverId case final serverId?) {
        await client.handover.updateHandover(
          serverId,
          cleanSummary,
          cleanedCompleted,
          cleanedRisks,
          cleanedInstructions,
          priority.name,
        );
      }

      final updatedRiskQuotes = <String, String>{
        for (final risk in cleanedRisks)
          risk: ?report.riskSourceQuotes[risk],
      };

      _reports[index] = report.copyWith(
        summary: cleanSummary,
        completedItems: cleanedCompleted,
        risksAndNotes: cleanedRisks,
        riskSourceQuotes: updatedRiskQuotes,
        nextShiftInstructions: cleanedInstructions,
        priority: priority,
      );
    } finally {
      _savingReports.remove(id);
      notifyListeners();
    }
  }

  Future<void> approveReport(String id) async {
    if (_savingReports.contains(id)) return;
    final index = _reports.indexWhere((report) => report.id == id);
    if (index == -1) throw StateError('Handover report not found.');

    final report = _reports[index];
    if (report.status == ReportStatus.approved) return;

    _savingReports.add(id);
    notifyListeners();
    try {
      final tasks = tasksForReport(id);
      final riskQuotes = _riskSourceQuotes(report.rawNotes);
      final saved = await client.handover.approveHandover(
        protocol.HandoverSubmission(
          employeeName: report.employeeName,
          shiftName: report.shiftTransitionLabel,
          handoverDate: report.date,
          sourceText: report.rawNotes,
          summary: report.summary,
          completedItems: report.completedItems,
          nextShiftInstructions: report.nextShiftInstructions,
          priority: report.priority.name,
          tasks: [
            for (final task in tasks)
              protocol.HandoverTaskInput(
                title: task.title,
                description: task.title,
                priority: task.priority.name,
                status: task.status.name,
                category: task.category.name,
                sourceQuote: task.sourceQuote,
              ),
          ],
          risks: [
            for (final risk in report.risksAndNotes)
              protocol.HandoverRiskInput(
                description: risk,
                severity: report.priority.name,
                sourceQuote:
                    report.riskSourceQuotes[risk] ?? riskQuotes[risk] ?? '',
              ),
          ],
        ),
      );

      _reports[index] = report.copyWith(
        status: ReportStatus.approved,
        approvedAt: saved.handover.approvedAt,
        isLocalDraft: false,
        serverId: saved.handover.id,
      );

      for (var taskIndex = 0; taskIndex < tasks.length; taskIndex++) {
        final localTaskIndex = _tasks.indexWhere(
          (task) => task.id == tasks[taskIndex].id,
        );
        if (localTaskIndex >= 0 && taskIndex < saved.tasks.length) {
          _tasks[localTaskIndex] = _tasks[localTaskIndex].copyWith(
            status: _statusFromName(saved.tasks[taskIndex].status),
          );
          _tasks[localTaskIndex] = _withServerId(
            _tasks[localTaskIndex],
            saved.tasks[taskIndex].id,
          );
        }
      }
    } finally {
      _savingReports.remove(id);
      notifyListeners();
    }
  }

  Future<void> updateTaskStatus(String taskId, TaskStatus newStatus) async {
    if (_updatingTasks.contains(taskId)) return;
    final index = _tasks.indexWhere((task) => task.id == taskId);
    if (index == -1) return;

    final task = _tasks[index];
    if (task.status == newStatus) return;

    _updatingTasks.add(taskId);
    notifyListeners();
    try {
      if (task.serverId case final serverId?) {
        await client.handover.updateTaskStatus(serverId, newStatus.name);
      }

      _tasks[index] = task.copyWith(status: newStatus);
    } finally {
      _updatingTasks.remove(taskId);
      notifyListeners();
    }
  }

  Future<void> addTask({
    required String title,
    required TaskPriority priority,
    required TaskCategory category,
    String sourceReportId = '',
  }) async {
    final cleanTitle = title.trim();
    if (cleanTitle.isEmpty) return;

    final saved = await client.handover.createTask(
      protocol.HandoverTaskInput(
        title: cleanTitle,
        description: cleanTitle,
        priority: priority.name,
        status: TaskStatus.pending.name,
        category: category.name,
        sourceQuote: '',
      ),
    );

    _tasks.insert(
      0,
      HandoverTask(
        id: 'task-${saved.id}',
        title: saved.title,
        priority: _priorityFromName(saved.priority),
        category: _categoryFromName(saved.category),
        status: _statusFromName(saved.status),
        sourceReportId: sourceReportId,
        sourceQuote: saved.sourceQuote,
        serverId: saved.id,
      ),
    );
    notifyListeners();
  }

  List<String> _cleanLines(List<String> lines) => lines
      .map((line) => line.trim())
      .where((line) => line.isNotEmpty)
      .toList();

  Map<String, String> _riskSourceQuotes(String sourceText) {
    final quotes = <String, String>{};
    for (final source in sourceText.split('\n')) {
      final clean = source.replaceFirst(RegExp(r'^\s*[-•*]\s*'), '').trim();
      final description = _stripPrefix(clean);
      if (description.isNotEmpty) quotes[description] = source;
    }
    return quotes;
  }

  List<String> _decodeStringList(String json) {
    final decoded = jsonDecode(json);
    if (decoded is! List<dynamic> || decoded.any((item) => item is! String)) {
      throw const FormatException('Saved handover list has an invalid format.');
    }
    return decoded.cast<String>();
  }

  ShiftType _shiftFromLabel(String label) {
    for (final shift in ShiftType.values) {
      if (shift.label.toLowerCase() == label.toLowerCase()) return shift;
    }
    throw FormatException('Saved handover has an unknown shift: $label');
  }

  TaskPriority _priorityFromName(String value) =>
      TaskPriority.values.firstWhere((priority) => priority.name == value);

  TaskStatus _statusFromName(String value) =>
      TaskStatus.values.firstWhere((status) => status.name == value);

  TaskCategory _categoryFromName(String value) =>
      TaskCategory.values.firstWhere((category) => category.name == value);

  ReportStatus _reportStatusFromName(String value) =>
      ReportStatus.values.firstWhere((status) => status.name == value);

  HandoverTask _withServerId(HandoverTask task, int? serverId) => HandoverTask(
    id: task.id,
    title: task.title,
    priority: task.priority,
    category: task.category,
    status: task.status,
    sourceReportId: task.sourceReportId,
    sourceQuote: task.sourceQuote,
    assignedTo: task.assignedTo,
    dueLabel: task.dueLabel,
    serverId: serverId,
  );

  String _stripPrefix(String line) {
    return line
        .replaceFirst(
          RegExp(
            r'^(done|completed|finished|resolved|risk|alert|urgent|warning|'
            r'issue|problem|next|incoming|tomorrow|remind|reminder|instruction|'
            r'todo|task|pending)\s*:\s*',
            caseSensitive: false,
          ),
          '',
        )
        .replaceFirst(RegExp(r'^\[(x|\s)\]\s*', caseSensitive: false), '')
        .replaceFirst(RegExp(r'^✓\s*'), '')
        .trim();
  }

  TaskPriority _inferPriority(String text) {
    final lower = text.toLowerCase();
    if (RegExp(
          r'\b(urgent|asap|immediately|critical|before)\b',
        ).hasMatch(lower) ||
        lower.contains('broken') ||
        lower.contains('empty')) {
      return TaskPriority.high;
    }
    if (RegExp(r'\b(wipe|organize|label|tidy)\b').hasMatch(lower)) {
      return TaskPriority.low;
    }
    return TaskPriority.medium;
  }

  TaskCategory _inferCategory(String text) {
    final lower = text.toLowerCase();
    if (RegExp(
      r'\b(milk|bean|syrup|cups|stock|order|delivery|inventory)\b',
    ).hasMatch(lower)) {
      return TaskCategory.inventory;
    }
    if (RegExp(
      r'\b(machine|grinder|fridge|oven|pos|espresso|equipment|latch)\b',
    ).hasMatch(lower)) {
      return TaskCategory.equipment;
    }
    if (RegExp(r'\b(clean|wipe|sanitize|mop|wash)\b').hasMatch(lower)) {
      return TaskCategory.cleaning;
    }
    if (RegExp(
      r'\b(prep|pastry|croissant|brew|batch|bake)\b',
    ).hasMatch(lower)) {
      return TaskCategory.prep;
    }
    if (RegExp(r'\b(cash|drawer|schedule|invoice)\b').hasMatch(lower)) {
      return TaskCategory.admin;
    }
    return TaskCategory.service;
  }
}
