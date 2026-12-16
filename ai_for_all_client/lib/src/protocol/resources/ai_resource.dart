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

abstract class AiResource
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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

  String category;

  String description;

  String url;

  String authorName;

  int upvotes;

  DateTime createdAt;

  /// Returns a shallow copy of this [AiResource]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
