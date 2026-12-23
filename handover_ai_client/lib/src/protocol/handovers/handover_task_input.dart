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

abstract class HandoverTaskInput
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HandoverTaskInput._({
    required this.title,
    required this.description,
    required this.priority,
    required this.status,
    required this.category,
    required this.sourceQuote,
  });

  factory HandoverTaskInput({
    required String title,
    required String description,
    required String priority,
    required String status,
    required String category,
    required String sourceQuote,
  }) = _HandoverTaskInputImpl;

  factory HandoverTaskInput.fromJson(Map<String, dynamic> jsonSerialization) {
    return HandoverTaskInput(
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      priority: jsonSerialization['priority'] as String,
      status: jsonSerialization['status'] as String,
      category: jsonSerialization['category'] as String,
      sourceQuote: jsonSerialization['sourceQuote'] as String,
    );
  }

  String title;

  String description;

  String priority;

  String status;

  String category;

  String sourceQuote;

  /// Returns a shallow copy of this [HandoverTaskInput]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HandoverTaskInput copyWith({
    String? title,
    String? description,
    String? priority,
    String? status,
    String? category,
    String? sourceQuote,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HandoverTaskInput',
      'title': title,
      'description': description,
      'priority': priority,
      'status': status,
      'category': category,
      'sourceQuote': sourceQuote,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HandoverTaskInput',
      'title': title,
      'description': description,
      'priority': priority,
      'status': status,
      'category': category,
      'sourceQuote': sourceQuote,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _HandoverTaskInputImpl extends HandoverTaskInput {
  _HandoverTaskInputImpl({
    required String title,
    required String description,
    required String priority,
    required String status,
    required String category,
    required String sourceQuote,
  }) : super._(
         title: title,
         description: description,
         priority: priority,
         status: status,
         category: category,
         sourceQuote: sourceQuote,
       );

  /// Returns a shallow copy of this [HandoverTaskInput]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HandoverTaskInput copyWith({
    String? title,
    String? description,
    String? priority,
    String? status,
    String? category,
    String? sourceQuote,
  }) {
    return HandoverTaskInput(
      title: title ?? this.title,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      category: category ?? this.category,
      sourceQuote: sourceQuote ?? this.sourceQuote,
    );
  }
}
