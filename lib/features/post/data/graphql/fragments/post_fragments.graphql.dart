import '../../../../../core/graphql/fragments/user_fragments.graphql.dart';
import 'package:gql/ast.dart';

class Fragment$PostModel {
  Fragment$PostModel({
    required this.author,
    required this.authorId,
    required this.createdAt,
    this.deletedAt,
    required this.description,
    required this.id,
    required this.isLiked,
    required this.likesCount,
    required this.mediaUrl,
    required this.title,
    required this.updatedAt,
    this.$__typename = 'PostModel',
  });

  factory Fragment$PostModel.fromJson(Map<String, dynamic> json) {
    final l$author = json['author'];
    final l$authorId = json['authorId'];
    final l$createdAt = json['createdAt'];
    final l$deletedAt = json['deletedAt'];
    final l$description = json['description'];
    final l$id = json['id'];
    final l$isLiked = json['isLiked'];
    final l$likesCount = json['likesCount'];
    final l$mediaUrl = json['mediaUrl'];
    final l$title = json['title'];
    final l$updatedAt = json['updatedAt'];
    final l$$__typename = json['__typename'];
    return Fragment$PostModel(
      author: Fragment$UserModel.fromJson((l$author as Map<String, dynamic>)),
      authorId: (l$authorId as String),
      createdAt: (l$createdAt as String),
      deletedAt: (l$deletedAt as String?),
      description: (l$description as String),
      id: (l$id as String),
      isLiked: (l$isLiked as bool),
      likesCount: (l$likesCount as num).toDouble(),
      mediaUrl: (l$mediaUrl as String),
      title: (l$title as String),
      updatedAt: (l$updatedAt as String),
      $__typename: (l$$__typename as String),
    );
  }

  final Fragment$UserModel author;

  final String authorId;

  final String createdAt;

  final String? deletedAt;

  final String description;

  final String id;

  final bool isLiked;

  final double likesCount;

  final String mediaUrl;

  final String title;

  final String updatedAt;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$author = author;
    _resultData['author'] = l$author.toJson();
    final l$authorId = authorId;
    _resultData['authorId'] = l$authorId;
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$deletedAt = deletedAt;
    _resultData['deletedAt'] = l$deletedAt;
    final l$description = description;
    _resultData['description'] = l$description;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$isLiked = isLiked;
    _resultData['isLiked'] = l$isLiked;
    final l$likesCount = likesCount;
    _resultData['likesCount'] = l$likesCount;
    final l$mediaUrl = mediaUrl;
    _resultData['mediaUrl'] = l$mediaUrl;
    final l$title = title;
    _resultData['title'] = l$title;
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$author = author;
    final l$authorId = authorId;
    final l$createdAt = createdAt;
    final l$deletedAt = deletedAt;
    final l$description = description;
    final l$id = id;
    final l$isLiked = isLiked;
    final l$likesCount = likesCount;
    final l$mediaUrl = mediaUrl;
    final l$title = title;
    final l$updatedAt = updatedAt;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$author,
      l$authorId,
      l$createdAt,
      l$deletedAt,
      l$description,
      l$id,
      l$isLiked,
      l$likesCount,
      l$mediaUrl,
      l$title,
      l$updatedAt,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$PostModel || runtimeType != other.runtimeType) {
      return false;
    }
    final l$author = author;
    final lOther$author = other.author;
    if (l$author != lOther$author) {
      return false;
    }
    final l$authorId = authorId;
    final lOther$authorId = other.authorId;
    if (l$authorId != lOther$authorId) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$deletedAt = deletedAt;
    final lOther$deletedAt = other.deletedAt;
    if (l$deletedAt != lOther$deletedAt) {
      return false;
    }
    final l$description = description;
    final lOther$description = other.description;
    if (l$description != lOther$description) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$isLiked = isLiked;
    final lOther$isLiked = other.isLiked;
    if (l$isLiked != lOther$isLiked) {
      return false;
    }
    final l$likesCount = likesCount;
    final lOther$likesCount = other.likesCount;
    if (l$likesCount != lOther$likesCount) {
      return false;
    }
    final l$mediaUrl = mediaUrl;
    final lOther$mediaUrl = other.mediaUrl;
    if (l$mediaUrl != lOther$mediaUrl) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (l$title != lOther$title) {
      return false;
    }
    final l$updatedAt = updatedAt;
    final lOther$updatedAt = other.updatedAt;
    if (l$updatedAt != lOther$updatedAt) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Fragment$PostModel on Fragment$PostModel {
  CopyWith$Fragment$PostModel<Fragment$PostModel> get copyWith =>
      CopyWith$Fragment$PostModel(this, (i) => i);
}

abstract class CopyWith$Fragment$PostModel<TRes> {
  factory CopyWith$Fragment$PostModel(
    Fragment$PostModel instance,
    TRes Function(Fragment$PostModel) then,
  ) = _CopyWithImpl$Fragment$PostModel;

  factory CopyWith$Fragment$PostModel.stub(TRes res) =
      _CopyWithStubImpl$Fragment$PostModel;

  TRes call({
    Fragment$UserModel? author,
    String? authorId,
    String? createdAt,
    String? deletedAt,
    String? description,
    String? id,
    bool? isLiked,
    double? likesCount,
    String? mediaUrl,
    String? title,
    String? updatedAt,
    String? $__typename,
  });
  CopyWith$Fragment$UserModel<TRes> get author;
}

class _CopyWithImpl$Fragment$PostModel<TRes>
    implements CopyWith$Fragment$PostModel<TRes> {
  _CopyWithImpl$Fragment$PostModel(this._instance, this._then);

  final Fragment$PostModel _instance;

  final TRes Function(Fragment$PostModel) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? author = _undefined,
    Object? authorId = _undefined,
    Object? createdAt = _undefined,
    Object? deletedAt = _undefined,
    Object? description = _undefined,
    Object? id = _undefined,
    Object? isLiked = _undefined,
    Object? likesCount = _undefined,
    Object? mediaUrl = _undefined,
    Object? title = _undefined,
    Object? updatedAt = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Fragment$PostModel(
      author: author == _undefined || author == null
          ? _instance.author
          : (author as Fragment$UserModel),
      authorId: authorId == _undefined || authorId == null
          ? _instance.authorId
          : (authorId as String),
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as String),
      deletedAt: deletedAt == _undefined
          ? _instance.deletedAt
          : (deletedAt as String?),
      description: description == _undefined || description == null
          ? _instance.description
          : (description as String),
      id: id == _undefined || id == null ? _instance.id : (id as String),
      isLiked: isLiked == _undefined || isLiked == null
          ? _instance.isLiked
          : (isLiked as bool),
      likesCount: likesCount == _undefined || likesCount == null
          ? _instance.likesCount
          : (likesCount as double),
      mediaUrl: mediaUrl == _undefined || mediaUrl == null
          ? _instance.mediaUrl
          : (mediaUrl as String),
      title: title == _undefined || title == null
          ? _instance.title
          : (title as String),
      updatedAt: updatedAt == _undefined || updatedAt == null
          ? _instance.updatedAt
          : (updatedAt as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Fragment$UserModel<TRes> get author {
    final local$author = _instance.author;
    return CopyWith$Fragment$UserModel(local$author, (e) => call(author: e));
  }
}

class _CopyWithStubImpl$Fragment$PostModel<TRes>
    implements CopyWith$Fragment$PostModel<TRes> {
  _CopyWithStubImpl$Fragment$PostModel(this._res);

  TRes _res;

  call({
    Fragment$UserModel? author,
    String? authorId,
    String? createdAt,
    String? deletedAt,
    String? description,
    String? id,
    bool? isLiked,
    double? likesCount,
    String? mediaUrl,
    String? title,
    String? updatedAt,
    String? $__typename,
  }) => _res;

  CopyWith$Fragment$UserModel<TRes> get author =>
      CopyWith$Fragment$UserModel.stub(_res);
}

const fragmentDefinitionPostModel = FragmentDefinitionNode(
  name: NameNode(value: 'PostModel'),
  typeCondition: TypeConditionNode(
    on: NamedTypeNode(name: NameNode(value: 'PostModel'), isNonNull: false),
  ),
  directives: [],
  selectionSet: SelectionSetNode(
    selections: [
      FieldNode(
        name: NameNode(value: 'author'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FragmentSpreadNode(
              name: NameNode(value: 'UserModel'),
              directives: [],
            ),
            FieldNode(
              name: NameNode(value: '__typename'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
          ],
        ),
      ),
      FieldNode(
        name: NameNode(value: 'authorId'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'createdAt'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'deletedAt'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'description'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'id'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'isLiked'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'likesCount'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'mediaUrl'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'title'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'updatedAt'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: '__typename'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
    ],
  ),
);
const documentNodeFragmentPostModel = DocumentNode(
  definitions: [fragmentDefinitionPostModel, fragmentDefinitionUserModel],
);
