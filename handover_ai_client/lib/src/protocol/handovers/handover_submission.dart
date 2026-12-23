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
import 'package:handover_ai_client/src/protocol/protocol.dart' as _icba2aag;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../handovers/handover_risk_input.dart' as _i07rcs4x;
import '../handovers/handover_task_input.dart' as _irujbde0;

abstract class HandoverSubmission
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HandoverSubmission._({
    required this.employeeName,
    required this.shiftName,
    required this.handoverDate,
    required this.sourceText,
    required this.summary,
    required this.completedItems,
    required this.nextShiftInstructions,
    required this.priority,
    required this.tasks,
    required this.risks,
  });

  factory HandoverSubmission({
    required String employeeName,
    required String shiftName,
    required DateTime handoverDate,
    required String sourceText,
    required String summary,
    required List<String> completedItems,
    required List<String> nextShiftInstructions,
    required String priority,
    required List<_irujbde0.HandoverTaskInput> tasks,
    required List<_i07rcs4x.HandoverRiskInput> risks,
  }) = _HandoverSubmissionImpl;

  factory HandoverSubmission.fromJson(Map<String, dynamic> jsonSerialization) {
    return HandoverSubmission(
      employeeName: jsonSerialization['employeeName'] as String,
      shiftName: jsonSerialization['shiftName'] as String,
      handoverDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['handoverDate'],
      ),
      sourceText: jsonSerialization['sourceText'] as String,
      summary: jsonSerialization['summary'] as String,
      completedItems: _icba2aag.Protocol().deserialize<List<String>>(
        jsonSerialization['completedItems'],
      ),
      nextShiftInstructions: _icba2aag.Protocol().deserialize<List<String>>(
        jsonSerialization['nextShiftInstructions'],
      ),
      priority: jsonSerialization['priority'] as String,
      tasks: _icba2aag.Protocol()
          .deserialize<List<_irujbde0.HandoverTaskInput>>(
            jsonSerialization['tasks'],
          ),
      risks: _icba2aag.Protocol()
          .deserialize<List<_i07rcs4x.HandoverRiskInput>>(
            jsonSerialization['risks'],
          ),
    );
  }

  String employeeName;

  String shiftName;

  DateTime handoverDate;

  String sourceText;

  String summary;

  List<String> completedItems;

  List<String> nextShiftInstructions;

  String priority;

  List<_irujbde0.HandoverTaskInput> tasks;

  List<_i07rcs4x.HandoverRiskInput> risks;

  /// Returns a shallow copy of this [HandoverSubmission]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HandoverSubmission copyWith({
    String? employeeName,
    String? shiftName,
    DateTime? handoverDate,
    String? sourceText,
    String? summary,
    List<String>? completedItems,
    List<String>? nextShiftInstructions,
    String? priority,
    List<_irujbde0.HandoverTaskInput>? tasks,
    List<_i07rcs4x.HandoverRiskInput>? risks,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HandoverSubmission',
      'employeeName': employeeName,
      'shiftName': shiftName,
      'handoverDate': handoverDate.toJson(),
      'sourceText': sourceText,
      'summary': summary,
      'completedItems': completedItems.toJson(),
      'nextShiftInstructions': nextShiftInstructions.toJson(),
      'priority': priority,
      'tasks': tasks.toJson(valueToJson: (v) => v.toJson()),
      'risks': risks.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HandoverSubmission',
      'employeeName': employeeName,
      'shiftName': shiftName,
      'handoverDate': handoverDate.toJson(),
      'sourceText': sourceText,
      'summary': summary,
      'completedItems': completedItems.toJson(),
      'nextShiftInstructions': nextShiftInstructions.toJson(),
      'priority': priority,
      'tasks': tasks.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'risks': risks.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _HandoverSubmissionImpl extends HandoverSubmission {
  _HandoverSubmissionImpl({
    required String employeeName,
    required String shiftName,
    required DateTime handoverDate,
    required String sourceText,
    required String summary,
    required List<String> completedItems,
    required List<String> nextShiftInstructions,
    required String priority,
    required List<_irujbde0.HandoverTaskInput> tasks,
    required List<_i07rcs4x.HandoverRiskInput> risks,
  }) : super._(
         employeeName: employeeName,
         shiftName: shiftName,
         handoverDate: handoverDate,
         sourceText: sourceText,
         summary: summary,
         completedItems: completedItems,
         nextShiftInstructions: nextShiftInstructions,
         priority: priority,
         tasks: tasks,
         risks: risks,
       );

  /// Returns a shallow copy of this [HandoverSubmission]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HandoverSubmission copyWith({
    String? employeeName,
    String? shiftName,
    DateTime? handoverDate,
    String? sourceText,
    String? summary,
    List<String>? completedItems,
    List<String>? nextShiftInstructions,
    String? priority,
    List<_irujbde0.HandoverTaskInput>? tasks,
    List<_i07rcs4x.HandoverRiskInput>? risks,
  }) {
    return HandoverSubmission(
      employeeName: employeeName ?? this.employeeName,
      shiftName: shiftName ?? this.shiftName,
      handoverDate: handoverDate ?? this.handoverDate,
      sourceText: sourceText ?? this.sourceText,
      summary: summary ?? this.summary,
      completedItems:
          completedItems ?? this.completedItems.map((e0) => e0).toList(),
      nextShiftInstructions:
          nextShiftInstructions ??
          this.nextShiftInstructions.map((e0) => e0).toList(),
      priority: priority ?? this.priority,
      tasks: tasks ?? this.tasks.map((e0) => e0.copyWith()).toList(),
      risks: risks ?? this.risks.map((e0) => e0.copyWith()).toList(),
    );
  }
}
