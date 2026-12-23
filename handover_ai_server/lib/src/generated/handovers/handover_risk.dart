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

abstract class HandoverRisk
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  HandoverRisk._({
    this.id,
    required this.handoverId,
    required this.description,
    required this.severity,
    required this.sourceQuote,
    required this.status,
    required this.createdAt,
    this.authUserId,
  });

  factory HandoverRisk({
    int? id,
    required int handoverId,
    required String description,
    required String severity,
    required String sourceQuote,
    required String status,
    required DateTime createdAt,
    _is.UuidValue? authUserId,
  }) = _HandoverRiskImpl;

  factory HandoverRisk.fromJson(Map<String, dynamic> jsonSerialization) {
    return HandoverRisk(
      id: jsonSerialization['id'] as int?,
      handoverId: jsonSerialization['handoverId'] as int,
      description: jsonSerialization['description'] as String,
      severity: jsonSerialization['severity'] as String,
      sourceQuote: jsonSerialization['sourceQuote'] as String,
      status: jsonSerialization['status'] as String,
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

  static final t = HandoverRiskTable();

  static const db = HandoverRiskRepository._();

  @override
  int? id;

  int handoverId;

  String description;

  String severity;

  String sourceQuote;

  String status;

  DateTime createdAt;

  _is.UuidValue? authUserId;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [HandoverRisk]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  HandoverRisk copyWith({
    int? id,
    int? handoverId,
    String? description,
    String? severity,
    String? sourceQuote,
    String? status,
    DateTime? createdAt,
    _is.UuidValue? authUserId = const _is.$UndefinedUuidValue(),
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
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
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

  static HandoverRiskInclude include() {
    return HandoverRiskInclude._();
  }

  static HandoverRiskIncludeList includeList({
    _is.WhereExpressionBuilder<HandoverRiskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HandoverRiskTable>? orderBy,
    _is.OrderByListBuilder<HandoverRiskTable>? orderByList,
    HandoverRiskInclude? include,
  }) {
    return HandoverRiskIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HandoverRisk.t),
      orderByList: orderByList?.call(HandoverRisk.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
    _is.UuidValue? authUserId,
  }) : super._(
         id: id,
         handoverId: handoverId,
         description: description,
         severity: severity,
         sourceQuote: sourceQuote,
         status: status,
         createdAt: createdAt,
         authUserId: authUserId,
       );

  /// Returns a shallow copy of this [HandoverRisk]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  HandoverRisk copyWith({
    Object? id = _Undefined,
    int? handoverId,
    String? description,
    String? severity,
    String? sourceQuote,
    String? status,
    DateTime? createdAt,
    _is.UuidValue? authUserId = const _is.$UndefinedUuidValue(),
  }) {
    return HandoverRisk(
      id: id is int? ? id : this.id,
      handoverId: handoverId ?? this.handoverId,
      description: description ?? this.description,
      severity: severity ?? this.severity,
      sourceQuote: sourceQuote ?? this.sourceQuote,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      authUserId: authUserId is _is.UndefinedSentinel
          ? this.authUserId
          : authUserId,
    );
  }
}

class HandoverRiskUpdateTable extends _is.UpdateTable<HandoverRiskTable> {
  HandoverRiskUpdateTable(super.table);

  _is.ColumnValue<int, int> handoverId(int value) => _is.ColumnValue(
    table.handoverId,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> severity(String value) => _is.ColumnValue(
    table.severity,
    value,
  );

  _is.ColumnValue<String, String> sourceQuote(String value) => _is.ColumnValue(
    table.sourceQuote,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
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

class HandoverRiskTable extends _is.Table<int?> {
  HandoverRiskTable({super.tableRelation}) : super(tableName: 'handover_risk') {
    updateTable = HandoverRiskUpdateTable(this);
    handoverId = _is.ColumnInt(
      'handoverId',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    severity = _is.ColumnString(
      'severity',
      this,
    );
    sourceQuote = _is.ColumnString(
      'sourceQuote',
      this,
    );
    status = _is.ColumnString(
      'status',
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

  late final HandoverRiskUpdateTable updateTable;

  late final _is.ColumnInt handoverId;

  late final _is.ColumnString description;

  late final _is.ColumnString severity;

  late final _is.ColumnString sourceQuote;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnUuid authUserId;

  @override
  List<_is.Column> get columns => [
    id,
    handoverId,
    description,
    severity,
    sourceQuote,
    status,
    createdAt,
    authUserId,
  ];
}

class HandoverRiskInclude extends _is.IncludeObject {
  HandoverRiskInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => HandoverRisk.t;
}

class HandoverRiskIncludeList extends _is.IncludeList {
  HandoverRiskIncludeList._({
    _is.WhereExpressionBuilder<HandoverRiskTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(HandoverRisk.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => HandoverRisk.t;
}

class HandoverRiskRepository {
  const HandoverRiskRepository._();

  /// Returns a list of [HandoverRisk]s matching the given query parameters.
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
  Future<List<HandoverRisk>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HandoverRiskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HandoverRiskTable>? orderBy,
    _is.OrderByListBuilder<HandoverRiskTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<HandoverRisk>(
      where: where?.call(HandoverRisk.t),
      orderBy: orderBy?.call(HandoverRisk.t),
      orderByList: orderByList?.call(HandoverRisk.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [HandoverRisk]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `HandoverRisk.t`.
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
  _ida.Stream<List<HandoverRisk>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HandoverRiskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HandoverRiskTable>? orderBy,
    _is.OrderByListBuilder<HandoverRiskTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<HandoverRisk>(
      where: where?.call(HandoverRisk.t),
      orderBy: orderBy?.call(HandoverRisk.t),
      orderByList: orderByList?.call(HandoverRisk.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [HandoverRisk] matching the given query parameters.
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
  Future<HandoverRisk?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HandoverRiskTable>? where,
    int? offset,
    _is.OrderByBuilder<HandoverRiskTable>? orderBy,
    _is.OrderByListBuilder<HandoverRiskTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<HandoverRisk>(
      where: where?.call(HandoverRisk.t),
      orderBy: orderBy?.call(HandoverRisk.t),
      orderByList: orderByList?.call(HandoverRisk.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [HandoverRisk] by its [id] or null if no such row exists.
  Future<HandoverRisk?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<HandoverRisk>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [HandoverRisk]s in the list and returns the inserted rows.
  ///
  /// The returned [HandoverRisk]s will have their `id` fields set.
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
  Future<List<HandoverRisk>> insert(
    _is.DatabaseSession session,
    List<HandoverRisk> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<HandoverRisk>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [HandoverRisk] and returns the inserted row.
  ///
  /// The returned [HandoverRisk] will have its `id` field set.
  Future<HandoverRisk> insertRow(
    _is.DatabaseSession session,
    HandoverRisk row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<HandoverRisk>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [HandoverRisk]s in the list and returns the resulting rows.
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
  /// The returned [HandoverRisk]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HandoverRisk>> upsert(
    _is.DatabaseSession session,
    List<HandoverRisk> rows, {
    required _is.ColumnSelections<HandoverRiskTable> conflictColumns,
    _is.ColumnSelections<HandoverRiskTable>? updateColumns,
    _is.WhereExpressionBuilder<HandoverRiskTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<HandoverRisk>(
      rows,
      conflictColumns: conflictColumns(HandoverRisk.t),
      updateColumns: updateColumns?.call(HandoverRisk.t),
      updateWhere: updateWhere?.call(HandoverRisk.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [HandoverRisk] and returns the resulting row.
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
  /// The returned [HandoverRisk] will have its `id` field set.
  Future<HandoverRisk?> upsertRow(
    _is.DatabaseSession session,
    HandoverRisk row, {
    required _is.ColumnSelections<HandoverRiskTable> conflictColumns,
    _is.ColumnSelections<HandoverRiskTable>? updateColumns,
    _is.WhereExpressionBuilder<HandoverRiskTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<HandoverRisk>(
      row,
      conflictColumns: conflictColumns(HandoverRisk.t),
      updateColumns: updateColumns?.call(HandoverRisk.t),
      updateWhere: updateWhere?.call(HandoverRisk.t),
      transaction: transaction,
    );
  }

  /// Updates all [HandoverRisk]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HandoverRisk>> update(
    _is.DatabaseSession session,
    List<HandoverRisk> rows, {
    _is.ColumnSelections<HandoverRiskTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<HandoverRisk>(
      rows,
      columns: columns?.call(HandoverRisk.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [HandoverRisk]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<HandoverRisk> updateRow(
    _is.DatabaseSession session,
    HandoverRisk row, {
    _is.ColumnSelections<HandoverRiskTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<HandoverRisk>(
      row,
      columns: columns?.call(HandoverRisk.t),
      transaction: transaction,
    );
  }

  /// Updates a single [HandoverRisk] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<HandoverRisk?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<HandoverRiskUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<HandoverRisk>(
      id,
      columnValues: columnValues(HandoverRisk.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [HandoverRisk]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HandoverRisk>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<HandoverRiskUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<HandoverRiskTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HandoverRiskTable>? orderBy,
    _is.OrderByListBuilder<HandoverRiskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<HandoverRisk>(
      columnValues: columnValues(HandoverRisk.t.updateTable),
      where: where(HandoverRisk.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HandoverRisk.t),
      orderByList: orderByList?.call(HandoverRisk.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [HandoverRisk]s in the list and returns the deleted rows.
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
  Future<List<HandoverRisk>> delete(
    _is.DatabaseSession session,
    List<HandoverRisk> rows, {
    _is.OrderByBuilder<HandoverRiskTable>? orderBy,
    _is.OrderByListBuilder<HandoverRiskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<HandoverRisk>(
      rows,
      orderBy: orderBy?.call(HandoverRisk.t),
      orderByList: orderByList?.call(HandoverRisk.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [HandoverRisk].
  Future<HandoverRisk> deleteRow(
    _is.DatabaseSession session,
    HandoverRisk row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<HandoverRisk>(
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
  Future<List<HandoverRisk>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HandoverRiskTable> where,
    _is.OrderByBuilder<HandoverRiskTable>? orderBy,
    _is.OrderByListBuilder<HandoverRiskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<HandoverRisk>(
      where: where(HandoverRisk.t),
      orderBy: orderBy?.call(HandoverRisk.t),
      orderByList: orderByList?.call(HandoverRisk.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HandoverRiskTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<HandoverRisk>(
      where: where?.call(HandoverRisk.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [HandoverRisk] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HandoverRiskTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<HandoverRisk>(
      where: where(HandoverRisk.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
