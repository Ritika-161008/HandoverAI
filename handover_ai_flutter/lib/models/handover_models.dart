enum ShiftType {
  morning('Morning'),
  afternoon('Afternoon'),
  evening('Evening'),
  closing('Closing');

  const ShiftType(this.label);
  final String label;
}

enum ReportStatus {
  draft('Draft'),
  approved('Approved');

  const ReportStatus(this.label);
  final String label;
}

enum TaskPriority {
  high('High'),
  medium('Medium'),
  low('Low');

  const TaskPriority(this.label);
  final String label;
}

enum TaskStatus {
  pending('Pending'),
  inProgress('In Progress'),
  completed('Completed');

  const TaskStatus(this.label);
  final String label;
}

enum TaskCategory {
  inventory('Inventory'),
  equipment('Equipment'),
  service('Service'),
  prep('Kitchen & Prep'),
  cleaning('Cleaning'),
  admin('Admin');

  const TaskCategory(this.label);
  final String label;
}

class HandoverTask {
  const HandoverTask({
    required this.id,
    required this.title,
    required this.priority,
    required this.category,
    required this.status,
    required this.sourceReportId,
    this.sourceQuote = '',
    this.assignedTo = '',
    this.dueLabel = '',
    this.serverId,
  });

  final String id;
  final String title;
  final TaskPriority priority;
  final TaskCategory category;
  final TaskStatus status;
  final String sourceReportId;
  final String sourceQuote;
  final String assignedTo;
  final String dueLabel;
  final int? serverId;

  HandoverTask copyWith({
    String? title,
    TaskPriority? priority,
    TaskCategory? category,
    TaskStatus? status,
    String? sourceQuote,
    String? assignedTo,
    String? dueLabel,
  }) {
    return HandoverTask(
      id: id,
      title: title ?? this.title,
      priority: priority ?? this.priority,
      category: category ?? this.category,
      status: status ?? this.status,
      sourceReportId: sourceReportId,
      sourceQuote: sourceQuote ?? this.sourceQuote,
      assignedTo: assignedTo ?? this.assignedTo,
      dueLabel: dueLabel ?? this.dueLabel,
      serverId: serverId,
    );
  }
}

class HandoverReport {
  const HandoverReport({
    required this.id,
    required this.employeeName,
    required this.outgoingShift,
    required this.incomingShift,
    required this.date,
    required this.rawNotes,
    required this.summary,
    required this.completedItems,
    required this.risksAndNotes,
    this.riskSourceQuotes = const {},
    required this.nextShiftInstructions,
    required this.priority,
    required this.status,
    required this.isLocalDraft,
    this.approvedAt,
    this.serverId,
  });

  final String id;
  final String employeeName;
  final ShiftType outgoingShift;
  final ShiftType incomingShift;
  final DateTime date;
  final String rawNotes;
  final String summary;
  final List<String> completedItems;
  final List<String> risksAndNotes;
  final Map<String, String> riskSourceQuotes;
  final List<String> nextShiftInstructions;
  final TaskPriority priority;
  final ReportStatus status;
  final bool isLocalDraft;
  final DateTime? approvedAt;
  final int? serverId;

  String get shiftTransitionLabel =>
      '${outgoingShift.label} → ${incomingShift.label}';

  HandoverReport copyWith({
    String? employeeName,
    ShiftType? outgoingShift,
    ShiftType? incomingShift,
    DateTime? date,
    String? rawNotes,
    String? summary,
    List<String>? completedItems,
    List<String>? risksAndNotes,
    Map<String, String>? riskSourceQuotes,
    List<String>? nextShiftInstructions,
    TaskPriority? priority,
    ReportStatus? status,
    bool? isLocalDraft,
    DateTime? approvedAt,
    int? serverId,
  }) {
    return HandoverReport(
      id: id,
      employeeName: employeeName ?? this.employeeName,
      outgoingShift: outgoingShift ?? this.outgoingShift,
      incomingShift: incomingShift ?? this.incomingShift,
      date: date ?? this.date,
      rawNotes: rawNotes ?? this.rawNotes,
      summary: summary ?? this.summary,
      completedItems: completedItems ?? this.completedItems,
      risksAndNotes: risksAndNotes ?? this.risksAndNotes,
      riskSourceQuotes: riskSourceQuotes ?? this.riskSourceQuotes,
      nextShiftInstructions:
          nextShiftInstructions ?? this.nextShiftInstructions,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      isLocalDraft: isLocalDraft ?? this.isLocalDraft,
      approvedAt: approvedAt ?? this.approvedAt,
      serverId: serverId ?? this.serverId,
    );
  }
}

/// Lightweight date formatting without pulling in `intl`.
String formatShortDate(DateTime date) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  return '${months[date.month - 1]} ${date.day}, ${date.year}';
}

String formatRelativeDay(DateTime date) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final target = DateTime(date.year, date.month, date.day);
  final diff = today.difference(target).inDays;

  if (diff == 0) return 'Today';
  if (diff == 1) return 'Yesterday';
  return formatShortDate(date);
}
