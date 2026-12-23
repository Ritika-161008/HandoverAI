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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class HandoverTask
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
    this.authUserId,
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
    _is.UuidValue? authUserId,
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
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['dueAt']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      authUserId: jsonSerialization['authUserId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['authUserId'],
            ),
    );
  }

  static final t = HandoverTaskTable();

  static const db = HandoverTaskRepository._();

  @override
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

  _is.UuidValue? authUserId;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [HandoverTask]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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
    DateTime? dueAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    _is.UuidValue? authUserId = const _is.$UndefinedUuidValue(),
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
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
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

  static HandoverTaskInclude include() {
    return HandoverTaskInclude._();
  }

  static HandoverTaskIncludeList includeList({
    _is.WhereExpressionBuilder<HandoverTaskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HandoverTaskTable>? orderBy,
    _is.OrderByListBuilder<HandoverTaskTable>? orderByList,
    HandoverTaskInclude? include,
  }) {
    return HandoverTaskIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HandoverTask.t),
      orderByList: orderByList?.call(HandoverTask.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
    _is.UuidValue? authUserId,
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
         authUserId: authUserId,
       );

  /// Returns a shallow copy of this [HandoverTask]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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
    DateTime? dueAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    _is.UuidValue? authUserId = const _is.$UndefinedUuidValue(),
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
      dueAt: dueAt is _is.UndefinedSentinel ? this.dueAt : dueAt,
      createdAt: createdAt ?? this.createdAt,
      authUserId: authUserId is _is.UndefinedSentinel
          ? this.authUserId
          : authUserId,
    );
  }
}

class HandoverTaskUpdateTable extends _is.UpdateTable<HandoverTaskTable> {
  HandoverTaskUpdateTable(super.table);

  _is.ColumnValue<int, int> handoverId(int? value) => _is.ColumnValue(
    table.handoverId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> priority(String value) => _is.ColumnValue(
    table.priority,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> sourceQuote(String value) => _is.ColumnValue(
    table.sourceQuote,
    value,
  );

  _is.ColumnValue<String, String> assignedTo(String? value) => _is.ColumnValue(
    table.assignedTo,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> dueAt(DateTime? value) => _is.ColumnValue(
    table.dueAt,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );
}

class HandoverTaskTable extends _is.Table<int?> {
  HandoverTaskTable({super.tableRelation}) : super(tableName: 'handover_task') {
    updateTable = HandoverTaskUpdateTable(this);
    handoverId = _is.ColumnInt(
      'handoverId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    priority = _is.ColumnString(
      'priority',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    sourceQuote = _is.ColumnString(
      'sourceQuote',
      this,
    );
    assignedTo = _is.ColumnString(
      'assignedTo',
      this,
    );
    dueAt = _is.ColumnDateTime(
      'dueAt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
  }

  late final HandoverTaskUpdateTable updateTable;

  late final _is.ColumnInt handoverId;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnString priority;

  late final _is.ColumnString status;

  late final _is.ColumnString category;

  late final _is.ColumnString sourceQuote;

  late final _is.ColumnString assignedTo;

  late final _is.ColumnDateTime dueAt;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnUuid authUserId;

  @override
  List<_is.Column> get columns => [
    id,
    handoverId,
    title,
    description,
    priority,
    status,
    category,
    sourceQuote,
    assignedTo,
    dueAt,
    createdAt,
    authUserId,
  ];
}

class HandoverTaskInclude extends _is.IncludeObject {
  HandoverTaskInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => HandoverTask.t;
}

class HandoverTaskIncludeList extends _is.IncludeList {
  HandoverTaskIncludeList._({
    _is.WhereExpressionBuilder<HandoverTaskTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(HandoverTask.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => HandoverTask.t;
}

class HandoverTaskRepository {
  const HandoverTaskRepository._();

  /// Returns a list of [HandoverTask]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<HandoverTask>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HandoverTaskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HandoverTaskTable>? orderBy,
    _is.OrderByListBuilder<HandoverTaskTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<HandoverTask>(
      where: where?.call(HandoverTask.t),
      orderBy: orderBy?.call(HandoverTask.t),
      orderByList: orderByList?.call(HandoverTask.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [HandoverTask]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `HandoverTask.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<HandoverTask>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HandoverTaskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HandoverTaskTable>? orderBy,
    _is.OrderByListBuilder<HandoverTaskTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<HandoverTask>(
      where: where?.call(HandoverTask.t),
      orderBy: orderBy?.call(HandoverTask.t),
      orderByList: orderByList?.call(HandoverTask.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [HandoverTask] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<HandoverTask?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HandoverTaskTable>? where,
    int? offset,
    _is.OrderByBuilder<HandoverTaskTable>? orderBy,
    _is.OrderByListBuilder<HandoverTaskTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<HandoverTask>(
      where: where?.call(HandoverTask.t),
      orderBy: orderBy?.call(HandoverTask.t),
      orderByList: orderByList?.call(HandoverTask.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [HandoverTask] by its [id] or null if no such row exists.
  Future<HandoverTask?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<HandoverTask>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [HandoverTask]s in the list and returns the inserted rows.
  ///
  /// The returned [HandoverTask]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HandoverTask>> insert(
    _is.DatabaseSession session,
    List<HandoverTask> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<HandoverTask>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [HandoverTask] and returns the inserted row.
  ///
  /// The returned [HandoverTask] will have its `id` field set.
  Future<HandoverTask> insertRow(
    _is.DatabaseSession session,
    HandoverTask row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<HandoverTask>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [HandoverTask]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [HandoverTask]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HandoverTask>> upsert(
    _is.DatabaseSession session,
    List<HandoverTask> rows, {
    required _is.ColumnSelections<HandoverTaskTable> conflictColumns,
    _is.ColumnSelections<HandoverTaskTable>? updateColumns,
    _is.WhereExpressionBuilder<HandoverTaskTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<HandoverTask>(
      rows,
      conflictColumns: conflictColumns(HandoverTask.t),
      updateColumns: updateColumns?.call(HandoverTask.t),
      updateWhere: updateWhere?.call(HandoverTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [HandoverTask] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [HandoverTask] will have its `id` field set.
  Future<HandoverTask?> upsertRow(
    _is.DatabaseSession session,
    HandoverTask row, {
    required _is.ColumnSelections<HandoverTaskTable> conflictColumns,
    _is.ColumnSelections<HandoverTaskTable>? updateColumns,
    _is.WhereExpressionBuilder<HandoverTaskTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<HandoverTask>(
      row,
      conflictColumns: conflictColumns(HandoverTask.t),
      updateColumns: updateColumns?.call(HandoverTask.t),
      updateWhere: updateWhere?.call(HandoverTask.t),
      transaction: transaction,
    );
  }

  /// Updates all [HandoverTask]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HandoverTask>> update(
    _is.DatabaseSession session,
    List<HandoverTask> rows, {
    _is.ColumnSelections<HandoverTaskTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<HandoverTask>(
      rows,
      columns: columns?.call(HandoverTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [HandoverTask]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<HandoverTask> updateRow(
    _is.DatabaseSession session,
    HandoverTask row, {
    _is.ColumnSelections<HandoverTaskTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<HandoverTask>(
      row,
      columns: columns?.call(HandoverTask.t),
      transaction: transaction,
    );
  }

  /// Updates a single [HandoverTask] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<HandoverTask?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<HandoverTaskUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<HandoverTask>(
      id,
      columnValues: columnValues(HandoverTask.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [HandoverTask]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HandoverTask>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<HandoverTaskUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<HandoverTaskTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HandoverTaskTable>? orderBy,
    _is.OrderByListBuilder<HandoverTaskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<HandoverTask>(
      columnValues: columnValues(HandoverTask.t.updateTable),
      where: where(HandoverTask.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HandoverTask.t),
      orderByList: orderByList?.call(HandoverTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [HandoverTask]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HandoverTask>> delete(
    _is.DatabaseSession session,
    List<HandoverTask> rows, {
    _is.OrderByBuilder<HandoverTaskTable>? orderBy,
    _is.OrderByListBuilder<HandoverTaskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<HandoverTask>(
      rows,
      orderBy: orderBy?.call(HandoverTask.t),
      orderByList: orderByList?.call(HandoverTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [HandoverTask].
  Future<HandoverTask> deleteRow(
    _is.DatabaseSession session,
    HandoverTask row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<HandoverTask>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HandoverTask>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HandoverTaskTable> where,
    _is.OrderByBuilder<HandoverTaskTable>? orderBy,
    _is.OrderByListBuilder<HandoverTaskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<HandoverTask>(
      where: where(HandoverTask.t),
      orderBy: orderBy?.call(HandoverTask.t),
      orderByList: orderByList?.call(HandoverTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HandoverTaskTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<HandoverTask>(
      where: where?.call(HandoverTask.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [HandoverTask] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HandoverTaskTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<HandoverTask>(
      where: where(HandoverTask.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
