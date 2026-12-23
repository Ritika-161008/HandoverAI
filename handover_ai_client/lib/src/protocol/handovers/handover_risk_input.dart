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

abstract class HandoverRiskInput
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HandoverRiskInput._({
    required this.description,
    required this.severity,
    required this.sourceQuote,
  });

  factory HandoverRiskInput({
    required String description,
    required String severity,
    required String sourceQuote,
  }) = _HandoverRiskInputImpl;

  factory HandoverRiskInput.fromJson(Map<String, dynamic> jsonSerialization) {
    return HandoverRiskInput(
      description: jsonSerialization['description'] as String,
      severity: jsonSerialization['severity'] as String,
      sourceQuote: jsonSerialization['sourceQuote'] as String,
    );
  }

  String description;

  String severity;

  String sourceQuote;

  /// Returns a shallow copy of this [HandoverRiskInput]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HandoverRiskInput copyWith({
    String? description,
    String? severity,
    String? sourceQuote,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HandoverRiskInput',
      'description': description,
      'severity': severity,
      'sourceQuote': sourceQuote,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HandoverRiskInput',
      'description': description,
      'severity': severity,
      'sourceQuote': sourceQuote,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _HandoverRiskInputImpl extends HandoverRiskInput {
  _HandoverRiskInputImpl({
    required String description,
    required String severity,
    required String sourceQuote,
  }) : super._(
         description: description,
         severity: severity,
         sourceQuote: sourceQuote,
       );

  /// Returns a shallow copy of this [HandoverRiskInput]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HandoverRiskInput copyWith({
    String? description,
    String? severity,
    String? sourceQuote,
  }) {
    return HandoverRiskInput(
      description: description ?? this.description,
      severity: severity ?? this.severity,
      sourceQuote: sourceQuote ?? this.sourceQuote,
    );
  }
}
