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

abstract class PromptTemplate
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  PromptTemplate._({
    this.id,
    required this.title,
    required this.useCase,
    required this.promptText,
    required this.authorName,
    required this.createdAt,
  });

  factory PromptTemplate({
    int? id,
    required String title,
    required String useCase,
    required String promptText,
    required String authorName,
    required DateTime createdAt,
  }) = _PromptTemplateImpl;

  factory PromptTemplate.fromJson(Map<String, dynamic> jsonSerialization) {
    return PromptTemplate(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      useCase: jsonSerialization['useCase'] as String,
      promptText: jsonSerialization['promptText'] as String,
      authorName: jsonSerialization['authorName'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = PromptTemplateTable();

  static const db = PromptTemplateRepository._();

  @override
  int? id;

  String title;

  String useCase;

  String promptText;

  String authorName;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PromptTemplate]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PromptTemplate copyWith({
    int? id,
    String? title,
    String? useCase,
    String? promptText,
    String? authorName,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PromptTemplate',
      if (id != null) 'id': id,
      'title': title,
      'useCase': useCase,
      'promptText': promptText,
      'authorName': authorName,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PromptTemplate',
      if (id != null) 'id': id,
      'title': title,
      'useCase': useCase,
      'promptText': promptText,
      'authorName': authorName,
      'createdAt': createdAt.toJson(),
    };
  }

  static PromptTemplateInclude include() {
    return PromptTemplateInclude._();
  }

  static PromptTemplateIncludeList includeList({
    _is.WhereExpressionBuilder<PromptTemplateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PromptTemplateTable>? orderBy,
    _is.OrderByListBuilder<PromptTemplateTable>? orderByList,
    PromptTemplateInclude? include,
  }) {
    return PromptTemplateIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PromptTemplate.t),
      orderByList: orderByList?.call(PromptTemplate.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PromptTemplateImpl extends PromptTemplate {
  _PromptTemplateImpl({
    int? id,
    required String title,
    required String useCase,
    required String promptText,
    required String authorName,
    required DateTime createdAt,
  }) : super._(
         id: id,
         title: title,
         useCase: useCase,
         promptText: promptText,
         authorName: authorName,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [PromptTemplate]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PromptTemplate copyWith({
    Object? id = _Undefined,
    String? title,
    String? useCase,
    String? promptText,
    String? authorName,
    DateTime? createdAt,
  }) {
    return PromptTemplate(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      useCase: useCase ?? this.useCase,
      promptText: promptText ?? this.promptText,
      authorName: authorName ?? this.authorName,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class PromptTemplateUpdateTable extends _is.UpdateTable<PromptTemplateTable> {
  PromptTemplateUpdateTable(super.table);

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> useCase(String value) => _is.ColumnValue(
    table.useCase,
    value,
  );

  _is.ColumnValue<String, String> promptText(String value) => _is.ColumnValue(
    table.promptText,
    value,
  );

  _is.ColumnValue<String, String> authorName(String value) => _is.ColumnValue(
    table.authorName,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class PromptTemplateTable extends _is.Table<int?> {
  PromptTemplateTable({super.tableRelation})
    : super(tableName: 'prompt_template') {
    updateTable = PromptTemplateUpdateTable(this);
    title = _is.ColumnString(
      'title',
      this,
    );
    useCase = _is.ColumnString(
      'useCase',
      this,
    );
    promptText = _is.ColumnString(
      'promptText',
      this,
    );
    authorName = _is.ColumnString(
      'authorName',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final PromptTemplateUpdateTable updateTable;

  late final _is.ColumnString title;

  late final _is.ColumnString useCase;

  late final _is.ColumnString promptText;

  late final _is.ColumnString authorName;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    title,
    useCase,
    promptText,
    authorName,
    createdAt,
  ];
}

class PromptTemplateInclude extends _is.IncludeObject {
  PromptTemplateInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PromptTemplate.t;
}

class PromptTemplateIncludeList extends _is.IncludeList {
  PromptTemplateIncludeList._({
    _is.WhereExpressionBuilder<PromptTemplateTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PromptTemplate.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PromptTemplate.t;
}

class PromptTemplateRepository {
  const PromptTemplateRepository._();

  /// Returns a list of [PromptTemplate]s matching the given query parameters.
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
  Future<List<PromptTemplate>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PromptTemplateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PromptTemplateTable>? orderBy,
    _is.OrderByListBuilder<PromptTemplateTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PromptTemplate>(
      where: where?.call(PromptTemplate.t),
      orderBy: orderBy?.call(PromptTemplate.t),
      orderByList: orderByList?.call(PromptTemplate.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PromptTemplate]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `PromptTemplate.t`.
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
  _ida.Stream<List<PromptTemplate>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PromptTemplateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PromptTemplateTable>? orderBy,
    _is.OrderByListBuilder<PromptTemplateTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PromptTemplate>(
      where: where?.call(PromptTemplate.t),
      orderBy: orderBy?.call(PromptTemplate.t),
      orderByList: orderByList?.call(PromptTemplate.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PromptTemplate] matching the given query parameters.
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
  Future<PromptTemplate?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PromptTemplateTable>? where,
    int? offset,
    _is.OrderByBuilder<PromptTemplateTable>? orderBy,
    _is.OrderByListBuilder<PromptTemplateTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PromptTemplate>(
      where: where?.call(PromptTemplate.t),
      orderBy: orderBy?.call(PromptTemplate.t),
      orderByList: orderByList?.call(PromptTemplate.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PromptTemplate] by its [id] or null if no such row exists.
  Future<PromptTemplate?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PromptTemplate>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PromptTemplate]s in the list and returns the inserted rows.
  ///
  /// The returned [PromptTemplate]s will have their `id` fields set.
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
  Future<List<PromptTemplate>> insert(
    _is.DatabaseSession session,
    List<PromptTemplate> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PromptTemplate>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PromptTemplate] and returns the inserted row.
  ///
  /// The returned [PromptTemplate] will have its `id` field set.
  Future<PromptTemplate> insertRow(
    _is.DatabaseSession session,
    PromptTemplate row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PromptTemplate>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PromptTemplate]s in the list and returns the resulting rows.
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
  /// The returned [PromptTemplate]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PromptTemplate>> upsert(
    _is.DatabaseSession session,
    List<PromptTemplate> rows, {
    required _is.ColumnSelections<PromptTemplateTable> conflictColumns,
    _is.ColumnSelections<PromptTemplateTable>? updateColumns,
    _is.WhereExpressionBuilder<PromptTemplateTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PromptTemplate>(
      rows,
      conflictColumns: conflictColumns(PromptTemplate.t),
      updateColumns: updateColumns?.call(PromptTemplate.t),
      updateWhere: updateWhere?.call(PromptTemplate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PromptTemplate] and returns the resulting row.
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
  /// The returned [PromptTemplate] will have its `id` field set.
  Future<PromptTemplate?> upsertRow(
    _is.DatabaseSession session,
    PromptTemplate row, {
    required _is.ColumnSelections<PromptTemplateTable> conflictColumns,
    _is.ColumnSelections<PromptTemplateTable>? updateColumns,
    _is.WhereExpressionBuilder<PromptTemplateTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PromptTemplate>(
      row,
      conflictColumns: conflictColumns(PromptTemplate.t),
      updateColumns: updateColumns?.call(PromptTemplate.t),
      updateWhere: updateWhere?.call(PromptTemplate.t),
      transaction: transaction,
    );
  }

  /// Updates all [PromptTemplate]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PromptTemplate>> update(
    _is.DatabaseSession session,
    List<PromptTemplate> rows, {
    _is.ColumnSelections<PromptTemplateTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PromptTemplate>(
      rows,
      columns: columns?.call(PromptTemplate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PromptTemplate]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PromptTemplate> updateRow(
    _is.DatabaseSession session,
    PromptTemplate row, {
    _is.ColumnSelections<PromptTemplateTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PromptTemplate>(
      row,
      columns: columns?.call(PromptTemplate.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PromptTemplate] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PromptTemplate?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PromptTemplateUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PromptTemplate>(
      id,
      columnValues: columnValues(PromptTemplate.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PromptTemplate]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PromptTemplate>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PromptTemplateUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PromptTemplateTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PromptTemplateTable>? orderBy,
    _is.OrderByListBuilder<PromptTemplateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PromptTemplate>(
      columnValues: columnValues(PromptTemplate.t.updateTable),
      where: where(PromptTemplate.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PromptTemplate.t),
      orderByList: orderByList?.call(PromptTemplate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PromptTemplate]s in the list and returns the deleted rows.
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
  Future<List<PromptTemplate>> delete(
    _is.DatabaseSession session,
    List<PromptTemplate> rows, {
    _is.OrderByBuilder<PromptTemplateTable>? orderBy,
    _is.OrderByListBuilder<PromptTemplateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PromptTemplate>(
      rows,
      orderBy: orderBy?.call(PromptTemplate.t),
      orderByList: orderByList?.call(PromptTemplate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PromptTemplate].
  Future<PromptTemplate> deleteRow(
    _is.DatabaseSession session,
    PromptTemplate row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PromptTemplate>(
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
  Future<List<PromptTemplate>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PromptTemplateTable> where,
    _is.OrderByBuilder<PromptTemplateTable>? orderBy,
    _is.OrderByListBuilder<PromptTemplateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PromptTemplate>(
      where: where(PromptTemplate.t),
      orderBy: orderBy?.call(PromptTemplate.t),
      orderByList: orderByList?.call(PromptTemplate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PromptTemplateTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PromptTemplate>(
      where: where?.call(PromptTemplate.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PromptTemplate] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PromptTemplateTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PromptTemplate>(
      where: where(PromptTemplate.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
