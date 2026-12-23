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

abstract class HandoverRisk
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HandoverRisk._({
    this.id,
    required this.handoverId,
    required this.description,
    required this.severity,
    required this.sourceQuote,
    required this.status,
    required this.createdAt,
  });

  factory HandoverRisk({
    int? id,
    required int handoverId,
    required String description,
    required String severity,
    required String sourceQuote,
    required String status,
    required DateTime createdAt,
  }) = _HandoverRiskImpl;

  factory HandoverRisk.fromJson(Map<String, dynamic> jsonSerialization) {
    return HandoverRisk(
      id: jsonSerialization['id'] as int?,
      handoverId: jsonSerialization['handoverId'] as int,
      description: jsonSerialization['description'] as String,
      severity: jsonSerialization['severity'] as String,
      sourceQuote: jsonSerialization['sourceQuote'] as String,
      status: jsonSerialization['status'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int handoverId;

  String description;

  String severity;

  String sourceQuote;

  String status;

  DateTime createdAt;

  /// Returns a shallow copy of this [HandoverRisk]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HandoverRisk copyWith({
    int? id,
    int? handoverId,
    String? description,
    String? severity,
    String? sourceQuote,
    String? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HandoverRisk',
      if (id != null) 'id': id,
      'handoverId': handoverId,
      'description': description,
      'severity': severity,
      'sourceQuote': sourceQuote,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HandoverRisk',
      if (id != null) 'id': id,
      'handoverId': handoverId,
      'description': description,
      'severity': severity,
      'sourceQuote': sourceQuote,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HandoverRiskImpl extends HandoverRisk {
  _HandoverRiskImpl({
    int? id,
    required int handoverId,
    required String description,
    required String severity,
    required String sourceQuote,
    required String status,
    required DateTime createdAt,
  }) : super._(
         id: id,
         handoverId: handoverId,
         description: description,
         severity: severity,
         sourceQuote: sourceQuote,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [HandoverRisk]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HandoverRisk copyWith({
    Object? id = _Undefined,
    int? handoverId,
    String? description,
    String? severity,
    String? sourceQuote,
    String? status,
    DateTime? createdAt,
  }) {
    return HandoverRisk(
      id: id is int? ? id : this.id,
      handoverId: handoverId ?? this.handoverId,
      description: description ?? this.description,
      severity: severity ?? this.severity,
      sourceQuote: sourceQuote ?? this.sourceQuote,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
