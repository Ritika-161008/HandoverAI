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

abstract class HandoverTask
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HandoverTask._({
    this.id,
    this.handoverId,
    required this.title,
    required this.description,
    required this.priority,
    required this.status,
    required this.category,
    required this.sourceQuote,
    this.assignedTo,
    this.dueAt,
    required this.createdAt,
  });

  factory HandoverTask({
    int? id,
    int? handoverId,
    required String title,
    required String description,
    required String priority,
    required String status,
    required String category,
    required String sourceQuote,
    String? assignedTo,
    DateTime? dueAt,
    required DateTime createdAt,
  }) = _HandoverTaskImpl;

  factory HandoverTask.fromJson(Map<String, dynamic> jsonSerialization) {
    return HandoverTask(
      id: jsonSerialization['id'] as int?,
      handoverId: jsonSerialization['handoverId'] as int?,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      priority: jsonSerialization['priority'] as String,
      status: jsonSerialization['status'] as String,
      category: jsonSerialization['category'] as String,
      sourceQuote: jsonSerialization['sourceQuote'] as String,
      assignedTo: jsonSerialization['assignedTo'] as String?,
      dueAt: jsonSerialization['dueAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['dueAt']),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int? handoverId;

  String title;

  String description;

  String priority;

  String status;

  String category;

  String sourceQuote;

  String? assignedTo;

  DateTime? dueAt;

  DateTime createdAt;

  /// Returns a shallow copy of this [HandoverTask]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HandoverTask copyWith({
    int? id,
    int? handoverId,
    String? title,
    String? description,
    String? priority,
    String? status,
    String? category,
    String? sourceQuote,
    String? assignedTo,
    DateTime? dueAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HandoverTask',
      if (id != null) 'id': id,
      if (handoverId != null) 'handoverId': handoverId,
      'title': title,
      'description': description,
      'priority': priority,
      'status': status,
      'category': category,
      'sourceQuote': sourceQuote,
      if (assignedTo != null) 'assignedTo': assignedTo,
      if (dueAt != null) 'dueAt': dueAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HandoverTask',
      if (id != null) 'id': id,
      if (handoverId != null) 'handoverId': handoverId,
      'title': title,
      'description': description,
      'priority': priority,
      'status': status,
      'category': category,
      'sourceQuote': sourceQuote,
      if (assignedTo != null) 'assignedTo': assignedTo,
      if (dueAt != null) 'dueAt': dueAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HandoverTaskImpl extends HandoverTask {
  _HandoverTaskImpl({
    int? id,
    int? handoverId,
    required String title,
    required String description,
    required String priority,
    required String status,
    required String category,
    required String sourceQuote,
    String? assignedTo,
    DateTime? dueAt,
    required DateTime createdAt,
  }) : super._(
         id: id,
         handoverId: handoverId,
         title: title,
         description: description,
         priority: priority,
         status: status,
         category: category,
         sourceQuote: sourceQuote,
         assignedTo: assignedTo,
         dueAt: dueAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [HandoverTask]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HandoverTask copyWith({
    Object? id = _Undefined,
    Object? handoverId = _Undefined,
    String? title,
    String? description,
    String? priority,
    String? status,
    String? category,
    String? sourceQuote,
    Object? assignedTo = _Undefined,
    DateTime? dueAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  }) {
    return HandoverTask(
      id: id is int? ? id : this.id,
      handoverId: handoverId is int? ? handoverId : this.handoverId,
      title: title ?? this.title,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      category: category ?? this.category,
      sourceQuote: sourceQuote ?? this.sourceQuote,
      assignedTo: assignedTo is String? ? assignedTo : this.assignedTo,
      dueAt: dueAt is _isc.UndefinedSentinel ? this.dueAt : dueAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
