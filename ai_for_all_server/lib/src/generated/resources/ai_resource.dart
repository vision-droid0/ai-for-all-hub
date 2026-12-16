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

abstract class AiResource
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  AiResource._({
    this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.url,
    required this.authorName,
    required this.upvotes,
    required this.createdAt,
  });

  factory AiResource({
    int? id,
    required String title,
    required String category,
    required String description,
    required String url,
    required String authorName,
    required int upvotes,
    required DateTime createdAt,
  }) = _AiResourceImpl;

  factory AiResource.fromJson(Map<String, dynamic> jsonSerialization) {
    return AiResource(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      category: jsonSerialization['category'] as String,
      description: jsonSerialization['description'] as String,
      url: jsonSerialization['url'] as String,
      authorName: jsonSerialization['authorName'] as String,
      upvotes: jsonSerialization['upvotes'] as int,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = AiResourceTable();

  static const db = AiResourceRepository._();

  @override
  int? id;

  String title;

  String category;

  String description;

  String url;

  String authorName;

  int upvotes;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [AiResource]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AiResource copyWith({
    int? id,
    String? title,
    String? category,
    String? description,
    String? url,
    String? authorName,
    int? upvotes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AiResource',
      if (id != null) 'id': id,
      'title': title,
      'category': category,
      'description': description,
      'url': url,
      'authorName': authorName,
      'upvotes': upvotes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AiResource',
      if (id != null) 'id': id,
      'title': title,
      'category': category,
      'description': description,
      'url': url,
      'authorName': authorName,
      'upvotes': upvotes,
      'createdAt': createdAt.toJson(),
    };
  }

  static AiResourceInclude include() {
    return AiResourceInclude._();
  }

  static AiResourceIncludeList includeList({
    _is.WhereExpressionBuilder<AiResourceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AiResourceTable>? orderBy,
    _is.OrderByListBuilder<AiResourceTable>? orderByList,
    AiResourceInclude? include,
  }) {
    return AiResourceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AiResource.t),
      orderByList: orderByList?.call(AiResource.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AiResourceImpl extends AiResource {
  _AiResourceImpl({
    int? id,
    required String title,
    required String category,
    required String description,
    required String url,
    required String authorName,
    required int upvotes,
    required DateTime createdAt,
  }) : super._(
         id: id,
         title: title,
         category: category,
         description: description,
         url: url,
         authorName: authorName,
         upvotes: upvotes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AiResource]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AiResource copyWith({
    Object? id = _Undefined,
    String? title,
    String? category,
    String? description,
    String? url,
    String? authorName,
    int? upvotes,
    DateTime? createdAt,
  }) {
    return AiResource(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      description: description ?? this.description,
      url: url ?? this.url,
      authorName: authorName ?? this.authorName,
      upvotes: upvotes ?? this.upvotes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class AiResourceUpdateTable extends _is.UpdateTable<AiResourceTable> {
  AiResourceUpdateTable(super.table);

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> url(String value) => _is.ColumnValue(
    table.url,
    value,
  );

  _is.ColumnValue<String, String> authorName(String value) => _is.ColumnValue(
    table.authorName,
    value,
  );

  _is.ColumnValue<int, int> upvotes(int value) => _is.ColumnValue(
    table.upvotes,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class AiResourceTable extends _is.Table<int?> {
  AiResourceTable({super.tableRelation}) : super(tableName: 'ai_resource') {
    updateTable = AiResourceUpdateTable(this);
    title = _is.ColumnString(
      'title',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    url = _is.ColumnString(
      'url',
      this,
    );
    authorName = _is.ColumnString(
      'authorName',
      this,
    );
    upvotes = _is.ColumnInt(
      'upvotes',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final AiResourceUpdateTable updateTable;

  late final _is.ColumnString title;

  late final _is.ColumnString category;

  late final _is.ColumnString description;

  late final _is.ColumnString url;

  late final _is.ColumnString authorName;

  late final _is.ColumnInt upvotes;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    title,
    category,
    description,
    url,
    authorName,
    upvotes,
    createdAt,
  ];
}

class AiResourceInclude extends _is.IncludeObject {
  AiResourceInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => AiResource.t;
}

class AiResourceIncludeList extends _is.IncludeList {
  AiResourceIncludeList._({
    _is.WhereExpressionBuilder<AiResourceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AiResource.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => AiResource.t;
}

class AiResourceRepository {
  const AiResourceRepository._();

  /// Returns a list of [AiResource]s matching the given query parameters.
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
  Future<List<AiResource>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AiResourceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AiResourceTable>? orderBy,
    _is.OrderByListBuilder<AiResourceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AiResource>(
      where: where?.call(AiResource.t),
      orderBy: orderBy?.call(AiResource.t),
      orderByList: orderByList?.call(AiResource.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AiResource]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `AiResource.t`.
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
  _ida.Stream<List<AiResource>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AiResourceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AiResourceTable>? orderBy,
    _is.OrderByListBuilder<AiResourceTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AiResource>(
      where: where?.call(AiResource.t),
      orderBy: orderBy?.call(AiResource.t),
      orderByList: orderByList?.call(AiResource.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AiResource] matching the given query parameters.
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
  Future<AiResource?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AiResourceTable>? where,
    int? offset,
    _is.OrderByBuilder<AiResourceTable>? orderBy,
    _is.OrderByListBuilder<AiResourceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AiResource>(
      where: where?.call(AiResource.t),
      orderBy: orderBy?.call(AiResource.t),
      orderByList: orderByList?.call(AiResource.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AiResource] by its [id] or null if no such row exists.
  Future<AiResource?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AiResource>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AiResource]s in the list and returns the inserted rows.
  ///
  /// The returned [AiResource]s will have their `id` fields set.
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
  Future<List<AiResource>> insert(
    _is.DatabaseSession session,
    List<AiResource> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AiResource>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AiResource] and returns the inserted row.
  ///
  /// The returned [AiResource] will have its `id` field set.
  Future<AiResource> insertRow(
    _is.DatabaseSession session,
    AiResource row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AiResource>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AiResource]s in the list and returns the resulting rows.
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
  /// The returned [AiResource]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AiResource>> upsert(
    _is.DatabaseSession session,
    List<AiResource> rows, {
    required _is.ColumnSelections<AiResourceTable> conflictColumns,
    _is.ColumnSelections<AiResourceTable>? updateColumns,
    _is.WhereExpressionBuilder<AiResourceTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AiResource>(
      rows,
      conflictColumns: conflictColumns(AiResource.t),
      updateColumns: updateColumns?.call(AiResource.t),
      updateWhere: updateWhere?.call(AiResource.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AiResource] and returns the resulting row.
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
  /// The returned [AiResource] will have its `id` field set.
  Future<AiResource?> upsertRow(
    _is.DatabaseSession session,
    AiResource row, {
    required _is.ColumnSelections<AiResourceTable> conflictColumns,
    _is.ColumnSelections<AiResourceTable>? updateColumns,
    _is.WhereExpressionBuilder<AiResourceTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AiResource>(
      row,
      conflictColumns: conflictColumns(AiResource.t),
      updateColumns: updateColumns?.call(AiResource.t),
      updateWhere: updateWhere?.call(AiResource.t),
      transaction: transaction,
    );
  }

  /// Updates all [AiResource]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AiResource>> update(
    _is.DatabaseSession session,
    List<AiResource> rows, {
    _is.ColumnSelections<AiResourceTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AiResource>(
      rows,
      columns: columns?.call(AiResource.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AiResource]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AiResource> updateRow(
    _is.DatabaseSession session,
    AiResource row, {
    _is.ColumnSelections<AiResourceTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AiResource>(
      row,
      columns: columns?.call(AiResource.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AiResource] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AiResource?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<AiResourceUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AiResource>(
      id,
      columnValues: columnValues(AiResource.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AiResource]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AiResource>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AiResourceUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<AiResourceTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AiResourceTable>? orderBy,
    _is.OrderByListBuilder<AiResourceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AiResource>(
      columnValues: columnValues(AiResource.t.updateTable),
      where: where(AiResource.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AiResource.t),
      orderByList: orderByList?.call(AiResource.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AiResource]s in the list and returns the deleted rows.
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
  Future<List<AiResource>> delete(
    _is.DatabaseSession session,
    List<AiResource> rows, {
    _is.OrderByBuilder<AiResourceTable>? orderBy,
    _is.OrderByListBuilder<AiResourceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AiResource>(
      rows,
      orderBy: orderBy?.call(AiResource.t),
      orderByList: orderByList?.call(AiResource.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AiResource].
  Future<AiResource> deleteRow(
    _is.DatabaseSession session,
    AiResource row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AiResource>(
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
  Future<List<AiResource>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AiResourceTable> where,
    _is.OrderByBuilder<AiResourceTable>? orderBy,
    _is.OrderByListBuilder<AiResourceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AiResource>(
      where: where(AiResource.t),
      orderBy: orderBy?.call(AiResource.t),
      orderByList: orderByList?.call(AiResource.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AiResourceTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AiResource>(
      where: where?.call(AiResource.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AiResource] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AiResourceTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AiResource>(
      where: where(AiResource.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
