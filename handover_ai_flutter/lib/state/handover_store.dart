import 'package:flutter/foundation.dart';

import '../models/handover_models.dart';

/// In-memory MVP store seeded with sample café data.
/// No backend persistence or AI processing is claimed yet; this will be wired
/// to Serverpod endpoints in the next phase.
class HandoverStore extends ChangeNotifier {
  HandoverStore() {
    _seedSampleData();
  }

  static const String restaurantName = 'The Daily Brew';

  final List<HandoverReport> _reports = [];
  final List<HandoverTask> _tasks = [];
  int _nextId = 100;

  List<HandoverReport> get reports {
    final sorted = List<HandoverReport>.from(_reports)
      ..sort((a, b) => b.date.compareTo(a.date));
    return List.unmodifiable(sorted);
  }

  List<HandoverTask> get tasks => List.unmodifiable(_tasks);

  int get pendingTasksCount =>
      _tasks.where((t) => t.status != TaskStatus.completed).length;

  int get highPriorityPendingCount => _tasks
      .where(
        (t) =>
            t.status != TaskStatus.completed && t.priority == TaskPriority.high,
      )
      .length;

  int get recentHandoversCount => _reports.length;

  HandoverReport? reportById(String id) {
    for (final report in _reports) {
      if (report.id == id) return report;
    }
    return null;
  }

  List<HandoverTask> tasksForReport(String reportId) =>
      _tasks.where((t) => t.sourceReportId == reportId).toList(growable: false);

  /// Creates a structured draft report directly from the employee's typed notes
  /// using simple deterministic line parsing (no AI generation claimed).
  HandoverReport createReportFromNotes({
    required String employeeName,
    required ShiftType outgoingShift,
    required ShiftType incomingShift,
    required DateTime date,
    required String rawNotes,
  }) {
    final reportId = 'r-${_nextId++}';
    final lines = rawNotes
        .split('\n')
        .map((line) => line.replaceFirst(RegExp(r'^\s*[-•*]\s*'), '').trim())
        .where((line) => line.isNotEmpty)
        .toList();

    final completed = <String>[];
    final pendingLines = <String>[];
    final risks = <String>[];
    final nextInstructions = <String>[];

    for (final line in lines) {
      final lower = line.toLowerCase();

      if (lower.startsWith('done:') ||
          lower.startsWith('completed:') ||
          lower.startsWith('[x]') ||
          line.startsWith('✓')) {
        completed.add(_stripPrefix(line));
      } else if (lower.startsWith('risk:') ||
          lower.startsWith('alert:') ||
          lower.startsWith('urgent:') ||
          lower.startsWith('warning:') ||
          lower.contains('broken') ||
          lower.contains('leak') ||
          lower.contains('out of ') ||
          lower.contains('low on ') ||
          lower.contains('temp ')) {
        risks.add(_stripPrefix(line));
      } else if (lower.startsWith('next:') ||
          lower.startsWith('incoming:') ||
          lower.startsWith('tomorrow:') ||
          lower.startsWith('remind:')) {
        nextInstructions.add(_stripPrefix(line));
      } else if (lower.startsWith('todo:') ||
          lower.startsWith('task:') ||
          lower.startsWith('pending:') ||
          lower.startsWith('[ ]')) {
        pendingLines.add(_stripPrefix(line));
      } else {
        pendingLines.add(line);
      }
    }

    final reportPriority = risks.isNotEmpty
        ? TaskPriority.high
        : pendingLines.isNotEmpty
        ? TaskPriority.medium
        : TaskPriority.low;

    final summary = lines.isEmpty
        ? 'No shift notes were entered.'
        : 'Organized ${lines.length} note${lines.length == 1 ? '' : 's'} from '
              '${employeeName.trim()}\'s ${outgoingShift.label.toLowerCase()} '
              'shift: ${completed.length} completed, ${pendingLines.length} '
              'pending, and ${risks.length} flagged '
              '${risks.length == 1 ? 'note' : 'notes'}.';

    final report = HandoverReport(
      id: reportId,
      employeeName: employeeName.trim(),
      outgoingShift: outgoingShift,
      incomingShift: incomingShift,
      date: date,
      rawNotes: rawNotes.trim(),
      summary: summary,
      completedItems: completed,
      risksAndNotes: risks,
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
          id: 't-${_nextId++}',
          title: item,
          priority: _inferPriority(item),
          category: _inferCategory(item),
          status: TaskStatus.pending,
          sourceReportId: reportId,
          dueLabel: '${incomingShift.label} shift',
        ),
      );
    }

    notifyListeners();
    return report;
  }

  void updateReport({
    required String id,
    required String summary,
    required List<String> completedItems,
    required List<String> risksAndNotes,
    required List<String> nextShiftInstructions,
    required TaskPriority priority,
  }) {
    final index = _reports.indexWhere((r) => r.id == id);
    if (index == -1) return;

    _reports[index] = _reports[index].copyWith(
      summary: summary.trim(),
      completedItems: completedItems
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList(),
      risksAndNotes: risksAndNotes
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList(),
      nextShiftInstructions: nextShiftInstructions
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList(),
      priority: priority,
    );
    notifyListeners();
  }

  void approveReport(String id) {
    final index = _reports.indexWhere((r) => r.id == id);
    if (index == -1) return;

    _reports[index] = _reports[index].copyWith(
      status: ReportStatus.approved,
      approvedAt: DateTime.now(),
    );
    notifyListeners();
  }

  void updateTaskStatus(String taskId, TaskStatus newStatus) {
    final index = _tasks.indexWhere((t) => t.id == taskId);
    if (index == -1) return;

    _tasks[index] = _tasks[index].copyWith(status: newStatus);
    notifyListeners();
  }

  void addTask({
    required String title,
    required TaskPriority priority,
    required TaskCategory category,
    String sourceReportId = '',
    String dueLabel = 'Next shift',
  }) {
    final cleanTitle = title.trim();
    if (cleanTitle.isEmpty) return;

    _tasks.insert(
      0,
      HandoverTask(
        id: 't-${_nextId++}',
        title: cleanTitle,
        priority: priority,
        category: category,
        status: TaskStatus.pending,
        sourceReportId: sourceReportId,
        dueLabel: dueLabel,
      ),
    );
    notifyListeners();
  }

  String _stripPrefix(String line) {
    return line
        .replaceFirst(
          RegExp(
            r'^(done|completed|risk|alert|urgent|warning|next|incoming|tomorrow|remind|todo|task|pending)\s*:\s*',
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
    if (lower.contains('urgent') ||
        lower.contains('asap') ||
        lower.contains('empty') ||
        lower.contains('broken') ||
        lower.contains('before')) {
      return TaskPriority.high;
    }
    if (lower.contains('wipe') ||
        lower.contains('organize') ||
        lower.contains('label')) {
      return TaskPriority.low;
    }
    return TaskPriority.medium;
  }

  TaskCategory _inferCategory(String text) {
    final lower = text.toLowerCase();
    if (lower.contains('milk') ||
        lower.contains('bean') ||
        lower.contains('syrup') ||
        lower.contains('cups') ||
        lower.contains('stock') ||
        lower.contains('order') ||
        lower.contains('delivery')) {
      return TaskCategory.inventory;
    }
    if (lower.contains('machine') ||
        lower.contains('grinder') ||
        lower.contains('fridge') ||
        lower.contains('oven') ||
        lower.contains('pos') ||
        lower.contains('espresso')) {
      return TaskCategory.equipment;
    }
    if (lower.contains('clean') ||
        lower.contains('wipe') ||
        lower.contains('sanitize') ||
        lower.contains('mop')) {
      return TaskCategory.cleaning;
    }
    if (lower.contains('prep') ||
        lower.contains('pastry') ||
        lower.contains('croissant') ||
        lower.contains('brew') ||
        lower.contains('batch')) {
      return TaskCategory.prep;
    }
    if (lower.contains('cash') ||
        lower.contains('drawer') ||
        lower.contains('schedule') ||
        lower.contains('invoice')) {
      return TaskCategory.admin;
    }
    return TaskCategory.service;
  }

  void _seedSampleData() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day, 14, 15);
    final yesterdayEvening = DateTime(
      now.year,
      now.month,
      now.day - 1,
      20,
      30,
    );
    final twoDaysAgo = DateTime(now.year, now.month, now.day - 2, 13, 45);

    _reports.addAll([
      HandoverReport(
        id: 'r-1',
        employeeName: 'Maya Patel',
        outgoingShift: ShiftType.morning,
        incomingShift: ShiftType.afternoon,
        date: today,
        rawNotes:
            'Sample morning handover notes for The Daily Brew.\n'
            'Done: Deep-cleaned steam wands and calibrated grinder #1.\n'
            'Risk: Oat milk down to 4 cartons ahead of the 3 PM rush.\n'
            'Next: Check cold brew tap line before closing.',
        summary:
            'Busy morning rush cleared smoothly with zero wait-time complaints. '
            'Espresso bar is dialed in, though oat milk and almond croissants '
            'need restocking before the afternoon crowd arrives.',
        completedItems: const [
          'Dialed in house espresso blend and calibrated grinder #1.',
          'Deep-cleaned both steam wands and backflushed group heads.',
          'Logged morning milk delivery and checked walk-in fridge temperature.',
          'Prepped two batches of cold brew concentrate for tomorrow.',
        ],
        risksAndNotes: const [
          'Oat milk is down to 4 cartons; backup order arrives tomorrow at 7 AM.',
          'Left side of the pastry display latch sticks slightly when rushed.',
        ],
        nextShiftInstructions: const [
          'Keep an eye on almond croissant inventory after 3:00 PM.',
          'Sanitize patio tables before the evening seating shift.',
          'Confirm Friday’s reserved catering tray count with Sam.',
        ],
        priority: TaskPriority.high,
        status: ReportStatus.draft,
        isLocalDraft: true,
      ),
      HandoverReport(
        id: 'r-2',
        employeeName: 'Lucas Meyer',
        outgoingShift: ShiftType.afternoon,
        incomingShift: ShiftType.closing,
        date: yesterdayEvening,
        rawNotes:
            'Sample afternoon handover notes.\n'
            'Done: Cash drawer balanced and iced tea station refreshed.',
        summary:
            'Steady afternoon with a small catering pickup at 4 PM. '
            'Front counter and bar stations are clean; closing checklist '
            'needs standard wipe-down and register close.',
        completedItems: const [
          'Completed 4:00 PM studio catering box pickup on time.',
          'Restocked 12 oz and 16 oz compostable lids at the condiment bar.',
          'Balanced mid-day cash drawer with no discrepancy.',
        ],
        risksAndNotes: const [
          'Receipt printer at register #2 intermittently skips a line.',
        ],
        nextShiftInstructions: const [
          'Empty and rinse the drip trays under both brewers.',
          'Lock the patio gate by 8:45 PM.',
        ],
        priority: TaskPriority.medium,
        status: ReportStatus.approved,
        isLocalDraft: false,
        approvedAt: yesterdayEvening.add(const Duration(minutes: 25)),
      ),
      HandoverReport(
        id: 'r-3',
        employeeName: 'Elena Brooks',
        outgoingShift: ShiftType.morning,
        incomingShift: ShiftType.afternoon,
        date: twoDaysAgo,
        rawNotes:
            'Sample handover notes from two days ago.\n'
            'Done: Weekly bean rotation updated and syrup pumps soaked.',
        summary:
            'Quiet weekday morning. All seasonal syrups were rotated and '
            'labeled, and retail bean shelves are neatly faced.',
        completedItems: const [
          'Rotated single-origin retail bags and updated roast dates.',
          'Soaked and dried all vanilla and hazelnut syrup pumps.',
          'Logged bakery waste sheet for the weekly manager review.',
        ],
        risksAndNotes: const [
          'No operational risks flagged during this shift.',
        ],
        nextShiftInstructions: const [
          'Start decaf batch brew by 2:30 PM if afternoon orders pick up.',
        ],
        priority: TaskPriority.low,
        status: ReportStatus.approved,
        isLocalDraft: false,
        approvedAt: twoDaysAgo.add(const Duration(minutes: 15)),
      ),
    ]);

    _tasks.addAll(const [
      HandoverTask(
        id: 't-1',
        title: 'Pick up 2 backup cases of oat milk from supplier',
        priority: TaskPriority.high,
        category: TaskCategory.inventory,
        status: TaskStatus.pending,
        sourceReportId: 'r-1',
        dueLabel: 'Before 3:00 PM',
      ),
      HandoverTask(
        id: 't-2',
        title: 'Restock almond croissants and blueberry scones',
        priority: TaskPriority.medium,
        category: TaskCategory.prep,
        status: TaskStatus.inProgress,
        sourceReportId: 'r-1',
        dueLabel: 'Afternoon shift',
      ),
      HandoverTask(
        id: 't-3',
        title: 'Check pastry case latch screw and flag maintenance',
        priority: TaskPriority.medium,
        category: TaskCategory.equipment,
        status: TaskStatus.pending,
        sourceReportId: 'r-1',
        dueLabel: 'Today',
      ),
      HandoverTask(
        id: 't-4',
        title: 'Replace receipt paper and clean sensor on register #2',
        priority: TaskPriority.high,
        category: TaskCategory.equipment,
        status: TaskStatus.pending,
        sourceReportId: 'r-2',
        dueLabel: 'Next opening',
      ),
      HandoverTask(
        id: 't-5',
        title: 'Sanitize patio tables and stack extra chairs',
        priority: TaskPriority.low,
        category: TaskCategory.cleaning,
        status: TaskStatus.completed,
        sourceReportId: 'r-1',
        dueLabel: 'Evening shift',
      ),
      HandoverTask(
        id: 't-6',
        title: 'Confirm Friday catering order count with Sam',
        priority: TaskPriority.low,
        category: TaskCategory.admin,
        status: TaskStatus.pending,
        sourceReportId: 'r-1',
        dueLabel: 'Tomorrow',
      ),
    ]);
  }
}
