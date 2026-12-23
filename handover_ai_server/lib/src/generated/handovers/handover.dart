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

abstract class Handover
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
    this.authUserId,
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
    _is.UuidValue? authUserId,
  }) = _HandoverImpl;

  factory Handover.fromJson(Map<String, dynamic> jsonSerialization) {
    return Handover(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      employeeName: jsonSerialization['employeeName'] as String?,
      shiftName: jsonSerialization['shiftName'] as String,
      handoverDate: jsonSerialization['handoverDate'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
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
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      approvedAt: jsonSerialization['approvedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['approvedAt']),
      authUserId: jsonSerialization['authUserId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['authUserId'],
            ),
    );
  }

  static final t = HandoverTable();

  static const db = HandoverRepository._();

  @override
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

  _is.UuidValue? authUserId;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Handover]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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
    DateTime? approvedAt = const _is.$UndefinedDateTime(),
    _is.UuidValue? authUserId = const _is.$UndefinedUuidValue(),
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
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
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

  static HandoverInclude include() {
    return HandoverInclude._();
  }

  static HandoverIncludeList includeList({
    _is.WhereExpressionBuilder<HandoverTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HandoverTable>? orderBy,
    _is.OrderByListBuilder<HandoverTable>? orderByList,
    HandoverInclude? include,
  }) {
    return HandoverIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Handover.t),
      orderByList: orderByList?.call(Handover.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
    _is.UuidValue? authUserId,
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
         authUserId: authUserId,
       );

  /// Returns a shallow copy of this [Handover]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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
    DateTime? approvedAt = const _is.$UndefinedDateTime(),
    _is.UuidValue? authUserId = const _is.$UndefinedUuidValue(),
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
      approvedAt: approvedAt is _is.UndefinedSentinel
          ? this.approvedAt
          : approvedAt,
      authUserId: authUserId is _is.UndefinedSentinel
          ? this.authUserId
          : authUserId,
    );
  }
}

class HandoverUpdateTable extends _is.UpdateTable<HandoverTable> {
  HandoverUpdateTable(super.table);

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> employeeName(String value) => _is.ColumnValue(
    table.employeeName,
    value,
  );

  _is.ColumnValue<String, String> shiftName(String value) => _is.ColumnValue(
    table.shiftName,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> handoverDate(DateTime value) =>
      _is.ColumnValue(
        table.handoverDate,
        value,
      );

  _is.ColumnValue<String, String> sourceText(String value) => _is.ColumnValue(
    table.sourceText,
    value,
  );

  _is.ColumnValue<String, String> summary(String value) => _is.ColumnValue(
    table.summary,
    value,
  );

  _is.ColumnValue<String, String> completedItemsJson(String value) =>
      _is.ColumnValue(
        table.completedItemsJson,
        value,
      );

  _is.ColumnValue<String, String> risksJson(String value) => _is.ColumnValue(
    table.risksJson,
    value,
  );

  _is.ColumnValue<String, String> nextShiftInstructionsJson(String value) =>
      _is.ColumnValue(
        table.nextShiftInstructionsJson,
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

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> approvedAt(DateTime? value) =>
      _is.ColumnValue(
        table.approvedAt,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );
}

class HandoverTable extends _is.Table<int?> {
  HandoverTable({super.tableRelation}) : super(tableName: 'handover') {
    updateTable = HandoverUpdateTable(this);
    title = _is.ColumnString(
      'title',
      this,
    );
    employeeName = _is.ColumnString(
      'employeeName',
      this,
      hasDefault: true,
    );
    shiftName = _is.ColumnString(
      'shiftName',
      this,
    );
    handoverDate = _is.ColumnDateTime(
      'handoverDate',
      this,
      hasDefault: true,
    );
    sourceText = _is.ColumnString(
      'sourceText',
      this,
    );
    summary = _is.ColumnString(
      'summary',
      this,
    );
    completedItemsJson = _is.ColumnString(
      'completedItemsJson',
      this,
      hasDefault: true,
    );
    risksJson = _is.ColumnString(
      'risksJson',
      this,
      hasDefault: true,
    );
    nextShiftInstructionsJson = _is.ColumnString(
      'nextShiftInstructionsJson',
      this,
      hasDefault: true,
    );
    priority = _is.ColumnString(
      'priority',
      this,
      hasDefault: true,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    approvedAt = _is.ColumnDateTime(
      'approvedAt',
      this,
    );
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
  }

  late final HandoverUpdateTable updateTable;

  late final _is.ColumnString title;

  late final _is.ColumnString employeeName;

  late final _is.ColumnString shiftName;

  late final _is.ColumnDateTime handoverDate;

  late final _is.ColumnString sourceText;

  late final _is.ColumnString summary;

  late final _is.ColumnString completedItemsJson;

  late final _is.ColumnString risksJson;

  late final _is.ColumnString nextShiftInstructionsJson;

  late final _is.ColumnString priority;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime approvedAt;

  late final _is.ColumnUuid authUserId;

  @override
  List<_is.Column> get columns => [
    id,
    title,
    employeeName,
    shiftName,
    handoverDate,
    sourceText,
    summary,
    completedItemsJson,
    risksJson,
    nextShiftInstructionsJson,
    priority,
    status,
    createdAt,
    approvedAt,
    authUserId,
  ];
}

class HandoverInclude extends _is.IncludeObject {
  HandoverInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Handover.t;
}

class HandoverIncludeList extends _is.IncludeList {
  HandoverIncludeList._({
    _is.WhereExpressionBuilder<HandoverTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Handover.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Handover.t;
}

class HandoverRepository {
  const HandoverRepository._();

  /// Returns a list of [Handover]s matching the given query parameters.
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
  Future<List<Handover>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HandoverTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HandoverTable>? orderBy,
    _is.OrderByListBuilder<HandoverTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Handover>(
      where: where?.call(Handover.t),
      orderBy: orderBy?.call(Handover.t),
      orderByList: orderByList?.call(Handover.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Handover]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Handover.t`.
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
  _ida.Stream<List<Handover>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HandoverTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HandoverTable>? orderBy,
    _is.OrderByListBuilder<HandoverTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Handover>(
      where: where?.call(Handover.t),
      orderBy: orderBy?.call(Handover.t),
      orderByList: orderByList?.call(Handover.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Handover] matching the given query parameters.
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
  Future<Handover?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HandoverTable>? where,
    int? offset,
    _is.OrderByBuilder<HandoverTable>? orderBy,
    _is.OrderByListBuilder<HandoverTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Handover>(
      where: where?.call(Handover.t),
      orderBy: orderBy?.call(Handover.t),
      orderByList: orderByList?.call(Handover.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Handover] by its [id] or null if no such row exists.
  Future<Handover?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Handover>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Handover]s in the list and returns the inserted rows.
  ///
  /// The returned [Handover]s will have their `id` fields set.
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
  Future<List<Handover>> insert(
    _is.DatabaseSession session,
    List<Handover> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Handover>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Handover] and returns the inserted row.
  ///
  /// The returned [Handover] will have its `id` field set.
  Future<Handover> insertRow(
    _is.DatabaseSession session,
    Handover row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Handover>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Handover]s in the list and returns the resulting rows.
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
  /// The returned [Handover]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Handover>> upsert(
    _is.DatabaseSession session,
    List<Handover> rows, {
    required _is.ColumnSelections<HandoverTable> conflictColumns,
    _is.ColumnSelections<HandoverTable>? updateColumns,
    _is.WhereExpressionBuilder<HandoverTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Handover>(
      rows,
      conflictColumns: conflictColumns(Handover.t),
      updateColumns: updateColumns?.call(Handover.t),
      updateWhere: updateWhere?.call(Handover.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Handover] and returns the resulting row.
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
  /// The returned [Handover] will have its `id` field set.
  Future<Handover?> upsertRow(
    _is.DatabaseSession session,
    Handover row, {
    required _is.ColumnSelections<HandoverTable> conflictColumns,
    _is.ColumnSelections<HandoverTable>? updateColumns,
    _is.WhereExpressionBuilder<HandoverTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Handover>(
      row,
      conflictColumns: conflictColumns(Handover.t),
      updateColumns: updateColumns?.call(Handover.t),
      updateWhere: updateWhere?.call(Handover.t),
      transaction: transaction,
    );
  }

  /// Updates all [Handover]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Handover>> update(
    _is.DatabaseSession session,
    List<Handover> rows, {
    _is.ColumnSelections<HandoverTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Handover>(
      rows,
      columns: columns?.call(Handover.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Handover]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Handover> updateRow(
    _is.DatabaseSession session,
    Handover row, {
    _is.ColumnSelections<HandoverTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Handover>(
      row,
      columns: columns?.call(Handover.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Handover] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Handover?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<HandoverUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Handover>(
      id,
      columnValues: columnValues(Handover.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Handover]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Handover>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<HandoverUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<HandoverTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HandoverTable>? orderBy,
    _is.OrderByListBuilder<HandoverTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Handover>(
      columnValues: columnValues(Handover.t.updateTable),
      where: where(Handover.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Handover.t),
      orderByList: orderByList?.call(Handover.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Handover]s in the list and returns the deleted rows.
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
  Future<List<Handover>> delete(
    _is.DatabaseSession session,
    List<Handover> rows, {
    _is.OrderByBuilder<HandoverTable>? orderBy,
    _is.OrderByListBuilder<HandoverTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Handover>(
      rows,
      orderBy: orderBy?.call(Handover.t),
      orderByList: orderByList?.call(Handover.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Handover].
  Future<Handover> deleteRow(
    _is.DatabaseSession session,
    Handover row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Handover>(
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
  Future<List<Handover>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HandoverTable> where,
    _is.OrderByBuilder<HandoverTable>? orderBy,
    _is.OrderByListBuilder<HandoverTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Handover>(
      where: where(Handover.t),
      orderBy: orderBy?.call(Handover.t),
      orderByList: orderByList?.call(Handover.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HandoverTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Handover>(
      where: where?.call(Handover.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Handover] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HandoverTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Handover>(
      where: where(Handover.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
