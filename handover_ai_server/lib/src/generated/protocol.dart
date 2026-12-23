/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:handover_ai_server/src/generated/handovers/handover.dart'
    as _irkm7zem;
import 'package:handover_ai_server/src/generated/handovers/handover_record.dart'
    as _igxka767;
import 'package:handover_ai_server/src/generated/handovers/handover_task.dart'
    as _i5akgymg;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'handovers/handover.dart' as _i84nzbc9;
import 'handovers/handover_record.dart' as _izz00a67;
import 'handovers/handover_risk.dart' as _i4eg7z7r;
import 'handovers/handover_risk_input.dart' as _iwpsg4h7;
import 'handovers/handover_submission.dart' as _i1ckunpr;
import 'handovers/handover_task.dart' as _i7jo7ahl;
import 'handovers/handover_task_input.dart' as _iiy82ejw;
export 'greetings/greeting.dart';
export 'handovers/handover.dart';
export 'handovers/handover_record.dart';
export 'handovers/handover_risk.dart';
export 'handovers/handover_risk_input.dart';
export 'handovers/handover_submission.dart';
export 'handovers/handover_task.dart';
export 'handovers/handover_task_input.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_i84nzbc9.Handover>,
          _is.getType<_izz00a67.HandoverRecord>,
          _is.getType<_i4eg7z7r.HandoverRisk>,
          _is.getType<_iwpsg4h7.HandoverRiskInput>,
          _is.getType<_i1ckunpr.HandoverSubmission>,
          _is.getType<_i7jo7ahl.HandoverTask>,
          _is.getType<_iiy82ejw.HandoverTaskInput>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_i84nzbc9.Handover?>,
          _is.getType<_izz00a67.HandoverRecord?>,
          _is.getType<_i4eg7z7r.HandoverRisk?>,
          _is.getType<_iwpsg4h7.HandoverRiskInput?>,
          _is.getType<_i1ckunpr.HandoverSubmission?>,
          _is.getType<_i7jo7ahl.HandoverTask?>,
          _is.getType<_iiy82ejw.HandoverTaskInput?>,
          _is.getType<List<_i7jo7ahl.HandoverTask>>,
          _is.getType<List<_i4eg7z7r.HandoverRisk>>,
          _is.getType<List<String>>,
          _is.getType<List<_iiy82ejw.HandoverTaskInput>>,
          _is.getType<List<_iwpsg4h7.HandoverRiskInput>>,
          _is.getType<List<_irkm7zem.Handover>>,
          _is.getType<List<_igxka767.HandoverRecord>>,
          _is.getType<List<_i5akgymg.HandoverTask>>,
          _is.getType<List<String>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'Greeting',
          'Handover',
          'HandoverRecord',
          'HandoverRisk',
          'HandoverRiskInput',
          'HandoverSubmission',
          'HandoverTask',
          'HandoverTaskInput',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'handover',
      dartName: 'Handover',
      schema: 'public',
      module: 'handover_ai',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'employeeName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'\'',
        ),
        _isp.ColumnDefinition(
          name: 'shiftName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'handoverDate',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'sourceText',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'summary',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'completedItemsJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'[]\'',
        ),
        _isp.ColumnDefinition(
          name: 'risksJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'[]\'',
        ),
        _isp.ColumnDefinition(
          name: 'nextShiftInstructionsJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'[]\'',
        ),
        _isp.ColumnDefinition(
          name: 'priority',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'medium\'',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'approvedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'handover_risk',
      dartName: 'HandoverRisk',
      schema: 'public',
      module: 'handover_ai',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'handoverId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'severity',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sourceQuote',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'handover_task',
      dartName: 'HandoverTask',
      schema: 'public',
      module: 'handover_ai',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'handoverId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'priority',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sourceQuote',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'assignedTo',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'dueAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _i84nzbc9.Handover) {
      return _i84nzbc9.Handover.fromJson(data) as T;
    }
    if (t == _izz00a67.HandoverRecord) {
      return _izz00a67.HandoverRecord.fromJson(data) as T;
    }
    if (t == _i4eg7z7r.HandoverRisk) {
      return _i4eg7z7r.HandoverRisk.fromJson(data) as T;
    }
    if (t == _iwpsg4h7.HandoverRiskInput) {
      return _iwpsg4h7.HandoverRiskInput.fromJson(data) as T;
    }
    if (t == _i1ckunpr.HandoverSubmission) {
      return _i1ckunpr.HandoverSubmission.fromJson(data) as T;
    }
    if (t == _i7jo7ahl.HandoverTask) {
      return _i7jo7ahl.HandoverTask.fromJson(data) as T;
    }
    if (t == _iiy82ejw.HandoverTaskInput) {
      return _iiy82ejw.HandoverTaskInput.fromJson(data) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i84nzbc9.Handover?>()) {
      return (data != null ? _i84nzbc9.Handover.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izz00a67.HandoverRecord?>()) {
      return (data != null ? _izz00a67.HandoverRecord.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i4eg7z7r.HandoverRisk?>()) {
      return (data != null ? _i4eg7z7r.HandoverRisk.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iwpsg4h7.HandoverRiskInput?>()) {
      return (data != null ? _iwpsg4h7.HandoverRiskInput.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i1ckunpr.HandoverSubmission?>()) {
      return (data != null ? _i1ckunpr.HandoverSubmission.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i7jo7ahl.HandoverTask?>()) {
      return (data != null ? _i7jo7ahl.HandoverTask.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iiy82ejw.HandoverTaskInput?>()) {
      return (data != null ? _iiy82ejw.HandoverTaskInput.fromJson(data) : null)
          as T;
    }
    if (t == List<_i7jo7ahl.HandoverTask>) {
      return (data as List)
              .map((e) => deserialize<_i7jo7ahl.HandoverTask>(e))
              .toList()
          as T;
    }
    if (t == List<_i4eg7z7r.HandoverRisk>) {
      return (data as List)
              .map((e) => deserialize<_i4eg7z7r.HandoverRisk>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_iiy82ejw.HandoverTaskInput>) {
      return (data as List)
              .map((e) => deserialize<_iiy82ejw.HandoverTaskInput>(e))
              .toList()
          as T;
    }
    if (t == List<_iwpsg4h7.HandoverRiskInput>) {
      return (data as List)
              .map((e) => deserialize<_iwpsg4h7.HandoverRiskInput>(e))
              .toList()
          as T;
    }
    if (t == List<_irkm7zem.Handover>) {
      return (data as List)
              .map((e) => deserialize<_irkm7zem.Handover>(e))
              .toList()
          as T;
    }
    if (t == List<_igxka767.HandoverRecord>) {
      return (data as List)
              .map((e) => deserialize<_igxka767.HandoverRecord>(e))
              .toList()
          as T;
    }
    if (t == List<_i5akgymg.HandoverTask>) {
      return (data as List)
              .map((e) => deserialize<_i5akgymg.HandoverTask>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _izw8z7ou.Greeting => 'Greeting',
      _i84nzbc9.Handover => 'Handover',
      _izz00a67.HandoverRecord => 'HandoverRecord',
      _i4eg7z7r.HandoverRisk => 'HandoverRisk',
      _iwpsg4h7.HandoverRiskInput => 'HandoverRiskInput',
      _i1ckunpr.HandoverSubmission => 'HandoverSubmission',
      _i7jo7ahl.HandoverTask => 'HandoverTask',
      _iiy82ejw.HandoverTaskInput => 'HandoverTaskInput',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('handover_ai.', '');
    }

    switch (data) {
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _i84nzbc9.Handover():
        return 'Handover';
      case _izz00a67.HandoverRecord():
        return 'HandoverRecord';
      case _i4eg7z7r.HandoverRisk():
        return 'HandoverRisk';
      case _iwpsg4h7.HandoverRiskInput():
        return 'HandoverRiskInput';
      case _i1ckunpr.HandoverSubmission():
        return 'HandoverSubmission';
      case _i7jo7ahl.HandoverTask():
        return 'HandoverTask';
      case _iiy82ejw.HandoverTaskInput():
        return 'HandoverTaskInput';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'Handover') {
      return deserialize<_i84nzbc9.Handover>(data['data']);
    }
    if (dataClassName == 'HandoverRecord') {
      return deserialize<_izz00a67.HandoverRecord>(data['data']);
    }
    if (dataClassName == 'HandoverRisk') {
      return deserialize<_i4eg7z7r.HandoverRisk>(data['data']);
    }
    if (dataClassName == 'HandoverRiskInput') {
      return deserialize<_iwpsg4h7.HandoverRiskInput>(data['data']);
    }
    if (dataClassName == 'HandoverSubmission') {
      return deserialize<_i1ckunpr.HandoverSubmission>(data['data']);
    }
    if (dataClassName == 'HandoverTask') {
      return deserialize<_i7jo7ahl.HandoverTask>(data['data']);
    }
    if (dataClassName == 'HandoverTaskInput') {
      return deserialize<_iiy82ejw.HandoverTaskInput>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('handover_ai', this);
    _iacs.Protocol().registerHostProtocol('handover_ai', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i84nzbc9.Handover:
        return _i84nzbc9.Handover.t;
      case _i4eg7z7r.HandoverRisk:
        return _i4eg7z7r.HandoverRisk.t;
      case _i7jo7ahl.HandoverTask:
        return _i7jo7ahl.HandoverTask.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'handover_ai';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
