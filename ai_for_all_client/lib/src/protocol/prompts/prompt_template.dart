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

abstract class PromptTemplate
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String title;

  String useCase;

  String promptText;

  String authorName;

  DateTime createdAt;

  /// Returns a shallow copy of this [PromptTemplate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
