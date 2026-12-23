/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class Handover
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Handover._({
    this.id,
    required this.title,
    String? employeeName,
    required this.shiftName,
    DateTime? handoverDate,
    required this.sourceText,
    required this.summary,
    String? completedItemsJson,
    String? risksJson,
    String? nextShiftInstructionsJson,
    String? priority,
    required this.status,
    required this.createdAt,
    this.approvedAt,
  }) : employeeName = employeeName ?? '',
       handoverDate = handoverDate ?? DateTime.now(),
       completedItemsJson = completedItemsJson ?? '[]',
       risksJson = risksJson ?? '[]',
       nextShiftInstructionsJson = nextShiftInstructionsJson ?? '[]',
       priority = priority ?? 'medium';

  factory Handover({
    int? id,
    required String title,
    String? employeeName,
    required String shiftName,
    DateTime? handoverDate,
    required String sourceText,
    required String summary,
    String? completedItemsJson,
    String? risksJson,
    String? nextShiftInstructionsJson,
    String? priority,
    required String status,
    required DateTime createdAt,
    DateTime? approvedAt,
  }) = _HandoverImpl;

  factory Handover.fromJson(Map<String, dynamic> jsonSerialization) {
    return Handover(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      employeeName: jsonSerialization['employeeName'] as String?,
      shiftName: jsonSerialization['shiftName'] as String,
      handoverDate: jsonSerialization['handoverDate'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['handoverDate'],
            ),
      sourceText: jsonSerialization['sourceText'] as String,
      summary: jsonSerialization['summary'] as String,
      completedItemsJson: jsonSerialization['completedItemsJson'] as String?,
      risksJson: jsonSerialization['risksJson'] as String?,
      nextShiftInstructionsJson:
          jsonSerialization['nextShiftInstructionsJson'] as String?,
      priority: jsonSerialization['priority'] as String?,
      status: jsonSerialization['status'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      approvedAt: jsonSerialization['approvedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['approvedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String title;

  String employeeName;

  String shiftName;

  DateTime handoverDate;

  String sourceText;

  String summary;

  String completedItemsJson;

  String risksJson;

  String nextShiftInstructionsJson;

  String priority;

  String status;

  DateTime createdAt;

  DateTime? approvedAt;

  /// Returns a shallow copy of this [Handover]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Handover copyWith({
    int? id,
    String? title,
    String? employeeName,
    String? shiftName,
    DateTime? handoverDate,
    String? sourceText,
    String? summary,
    String? completedItemsJson,
    String? risksJson,
    String? nextShiftInstructionsJson,
    String? priority,
    String? status,
    DateTime? createdAt,
    DateTime? approvedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Handover',
      if (id != null) 'id': id,
      'title': title,
      'employeeName': employeeName,
      'shiftName': shiftName,
      'handoverDate': handoverDate.toJson(),
      'sourceText': sourceText,
      'summary': summary,
      'completedItemsJson': completedItemsJson,
      'risksJson': risksJson,
      'nextShiftInstructionsJson': nextShiftInstructionsJson,
      'priority': priority,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (approvedAt != null) 'approvedAt': approvedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Handover',
      if (id != null) 'id': id,
      'title': title,
      'employeeName': employeeName,
      'shiftName': shiftName,
      'handoverDate': handoverDate.toJson(),
      'sourceText': sourceText,
      'summary': summary,
      'completedItemsJson': completedItemsJson,
      'risksJson': risksJson,
      'nextShiftInstructionsJson': nextShiftInstructionsJson,
      'priority': priority,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (approvedAt != null) 'approvedAt': approvedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HandoverImpl extends Handover {
  _HandoverImpl({
    int? id,
    required String title,
    String? employeeName,
    required String shiftName,
    DateTime? handoverDate,
    required String sourceText,
    required String summary,
    String? completedItemsJson,
    String? risksJson,
    String? nextShiftInstructionsJson,
    String? priority,
    required String status,
    required DateTime createdAt,
    DateTime? approvedAt,
  }) : super._(
         id: id,
         title: title,
         employeeName: employeeName,
         shiftName: shiftName,
         handoverDate: handoverDate,
         sourceText: sourceText,
         summary: summary,
         completedItemsJson: completedItemsJson,
         risksJson: risksJson,
         nextShiftInstructionsJson: nextShiftInstructionsJson,
         priority: priority,
         status: status,
         createdAt: createdAt,
         approvedAt: approvedAt,
       );

  /// Returns a shallow copy of this [Handover]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Handover copyWith({
    Object? id = _Undefined,
    String? title,
    String? employeeName,
    String? shiftName,
    DateTime? handoverDate,
    String? sourceText,
    String? summary,
    String? completedItemsJson,
    String? risksJson,
    String? nextShiftInstructionsJson,
    String? priority,
    String? status,
    DateTime? createdAt,
    DateTime? approvedAt = const _isc.$UndefinedDateTime(),
  }) {
    return Handover(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      employeeName: employeeName ?? this.employeeName,
      shiftName: shiftName ?? this.shiftName,
      handoverDate: handoverDate ?? this.handoverDate,
      sourceText: sourceText ?? this.sourceText,
      summary: summary ?? this.summary,
      completedItemsJson: completedItemsJson ?? this.completedItemsJson,
      risksJson: risksJson ?? this.risksJson,
      nextShiftInstructionsJson:
          nextShiftInstructionsJson ?? this.nextShiftInstructionsJson,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      approvedAt: approvedAt is _isc.UndefinedSentinel
          ? this.approvedAt
          : approvedAt,
    );
  }
}
