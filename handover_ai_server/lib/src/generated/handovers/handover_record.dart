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
import 'package:handover_ai_server/src/generated/protocol.dart' as _idb8bbk5;
import 'package:serverpod/serverpod.dart' as _is;
import '../handovers/handover.dart' as _i7whjtkd;
import '../handovers/handover_risk.dart' as _izk6dvhf;
import '../handovers/handover_task.dart' as _izwkhwo1;

abstract class HandoverRecord
    implements _is.SerializableModel, _is.ProtocolSerialization {
  HandoverRecord._({
    required this.handover,
    required this.tasks,
    required this.risks,
  });

  factory HandoverRecord({
    required _i7whjtkd.Handover handover,
    required List<_izwkhwo1.HandoverTask> tasks,
    required List<_izk6dvhf.HandoverRisk> risks,
  }) = _HandoverRecordImpl;

  factory HandoverRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return HandoverRecord(
      handover: _idb8bbk5.Protocol().deserialize<_i7whjtkd.Handover>(
        jsonSerialization['handover'],
      ),
      tasks: _idb8bbk5.Protocol().deserialize<List<_izwkhwo1.HandoverTask>>(
        jsonSerialization['tasks'],
      ),
      risks: _idb8bbk5.Protocol().deserialize<List<_izk6dvhf.HandoverRisk>>(
        jsonSerialization['risks'],
      ),
    );
  }

  _i7whjtkd.Handover handover;

  List<_izwkhwo1.HandoverTask> tasks;

  List<_izk6dvhf.HandoverRisk> risks;

  /// Returns a shallow copy of this [HandoverRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  HandoverRecord copyWith({
    _i7whjtkd.Handover? handover,
    List<_izwkhwo1.HandoverTask>? tasks,
    List<_izk6dvhf.HandoverRisk>? risks,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HandoverRecord',
      'handover': handover.toJson(),
      'tasks': tasks.toJson(valueToJson: (v) => v.toJson()),
      'risks': risks.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HandoverRecord',
      'handover': handover.toJsonForProtocol(),
      'tasks': tasks.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'risks': risks.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _HandoverRecordImpl extends HandoverRecord {
  _HandoverRecordImpl({
    required _i7whjtkd.Handover handover,
    required List<_izwkhwo1.HandoverTask> tasks,
    required List<_izk6dvhf.HandoverRisk> risks,
  }) : super._(
         handover: handover,
         tasks: tasks,
         risks: risks,
       );

  /// Returns a shallow copy of this [HandoverRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  HandoverRecord copyWith({
    _i7whjtkd.Handover? handover,
    List<_izwkhwo1.HandoverTask>? tasks,
    List<_izk6dvhf.HandoverRisk>? risks,
  }) {
    return HandoverRecord(
      handover: handover ?? this.handover.copyWith(),
      tasks: tasks ?? this.tasks.map((e0) => e0.copyWith()).toList(),
      risks: risks ?? this.risks.map((e0) => e0.copyWith()).toList(),
    );
  }
}
