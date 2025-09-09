import '../../../../../core/graphql/fragments/user_fragments.graphql.dart';
import '../../../../../core/graphql/schema.graphql.dart';
import '../fragments/post_fragments.graphql.dart';
import 'package:gql/ast.dart';

class Variables$Query$GetPosts {
  factory Variables$Query$GetPosts({required Input$FindPostsRequest input}) =>
      Variables$Query$GetPosts._({r'input': input});

  Variables$Query$GetPosts._(this._$data);

  factory Variables$Query$GetPosts.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$FindPostsRequest.fromJson(
      (l$input as Map<String, dynamic>),
    );
    return Variables$Query$GetPosts._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$FindPostsRequest get input =>
      (_$data['input'] as Input$FindPostsRequest);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Query$GetPosts<Variables$Query$GetPosts> get copyWith =>
      CopyWith$Variables$Query$GetPosts(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetPosts ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$input = input;
    final lOther$input = other.input;
    if (l$input != lOther$input) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$input = input;
    return Object.hashAll([l$input]);
  }
}

abstract class CopyWith$Variables$Query$GetPosts<TRes> {
  factory CopyWith$Variables$Query$GetPosts(
    Variables$Query$GetPosts instance,
    TRes Function(Variables$Query$GetPosts) then,
  ) = _CopyWithImpl$Variables$Query$GetPosts;

  factory CopyWith$Variables$Query$GetPosts.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$GetPosts;

  TRes call({Input$FindPostsRequest? input});
}

class _CopyWithImpl$Variables$Query$GetPosts<TRes>
    implements CopyWith$Variables$Query$GetPosts<TRes> {
  _CopyWithImpl$Variables$Query$GetPosts(this._instance, this._then);

  final Variables$Query$GetPosts _instance;

  final TRes Function(Variables$Query$GetPosts) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Query$GetPosts._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$FindPostsRequest),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$GetPosts<TRes>
    implements CopyWith$Variables$Query$GetPosts<TRes> {
  _CopyWithStubImpl$Variables$Query$GetPosts(this._res);

  TRes _res;

  call({Input$FindPostsRequest? input}) => _res;
}

class Query$GetPosts {
  Query$GetPosts({required this.posts, this.$__typename = 'Query'});

  factory Query$GetPosts.fromJson(Map<String, dynamic> json) {
    final l$posts = json['posts'];
    final l$$__typename = json['__typename'];
    return Query$GetPosts(
      posts: Query$GetPosts$posts.fromJson((l$posts as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$GetPosts$posts posts;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$posts = posts;
    _resultData['posts'] = l$posts.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$posts = posts;
    final l$$__typename = $__typename;
    return Object.hashAll([l$posts, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetPosts || runtimeType != other.runtimeType) {
      return false;
    }
    final l$posts = posts;
    final lOther$posts = other.posts;
    if (l$posts != lOther$posts) {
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

extension UtilityExtension$Query$GetPosts on Query$GetPosts {
  CopyWith$Query$GetPosts<Query$GetPosts> get copyWith =>
      CopyWith$Query$GetPosts(this, (i) => i);
}

abstract class CopyWith$Query$GetPosts<TRes> {
  factory CopyWith$Query$GetPosts(
    Query$GetPosts instance,
    TRes Function(Query$GetPosts) then,
  ) = _CopyWithImpl$Query$GetPosts;

  factory CopyWith$Query$GetPosts.stub(TRes res) =
      _CopyWithStubImpl$Query$GetPosts;

  TRes call({Query$GetPosts$posts? posts, String? $__typename});
  CopyWith$Query$GetPosts$posts<TRes> get posts;
}

class _CopyWithImpl$Query$GetPosts<TRes>
    implements CopyWith$Query$GetPosts<TRes> {
  _CopyWithImpl$Query$GetPosts(this._instance, this._then);

  final Query$GetPosts _instance;

  final TRes Function(Query$GetPosts) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? posts = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Query$GetPosts(
          posts: posts == _undefined || posts == null
              ? _instance.posts
              : (posts as Query$GetPosts$posts),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );

  CopyWith$Query$GetPosts$posts<TRes> get posts {
    final local$posts = _instance.posts;
    return CopyWith$Query$GetPosts$posts(local$posts, (e) => call(posts: e));
  }
}

class _CopyWithStubImpl$Query$GetPosts<TRes>
    implements CopyWith$Query$GetPosts<TRes> {
  _CopyWithStubImpl$Query$GetPosts(this._res);

  TRes _res;

  call({Query$GetPosts$posts? posts, String? $__typename}) => _res;

  CopyWith$Query$GetPosts$posts<TRes> get posts =>
      CopyWith$Query$GetPosts$posts.stub(_res);
}

const documentNodeQueryGetPosts = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetPosts'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'FindPostsRequest'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'posts'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'input'),
                value: VariableNode(name: NameNode(value: 'input')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'data'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FragmentSpreadNode(
                        name: NameNode(value: 'PostModel'),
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
                  name: NameNode(value: 'pageInfo'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'afterCursor'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'count'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'perPage'),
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
            name: NameNode(value: '__typename'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
        ],
      ),
    ),
    fragmentDefinitionPostModel,
    fragmentDefinitionUserModel,
  ],
);

class Query$GetPosts$posts {
  Query$GetPosts$posts({
    this.data,
    this.pageInfo,
    this.$__typename = 'FindPostsPaginationResponse',
  });

  factory Query$GetPosts$posts.fromJson(Map<String, dynamic> json) {
    final l$data = json['data'];
    final l$pageInfo = json['pageInfo'];
    final l$$__typename = json['__typename'];
    return Query$GetPosts$posts(
      data: (l$data as List<dynamic>?)
          ?.map((e) => Fragment$PostModel.fromJson((e as Map<String, dynamic>)))
          .toList(),
      pageInfo: l$pageInfo == null
          ? null
          : Query$GetPosts$posts$pageInfo.fromJson(
              (l$pageInfo as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Fragment$PostModel>? data;

  final Query$GetPosts$posts$pageInfo? pageInfo;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$data = data;
    _resultData['data'] = l$data?.map((e) => e.toJson()).toList();
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$data = data;
    final l$pageInfo = pageInfo;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$data == null ? null : Object.hashAll(l$data.map((v) => v)),
      l$pageInfo,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetPosts$posts || runtimeType != other.runtimeType) {
      return false;
    }
    final l$data = data;
    final lOther$data = other.data;
    if (l$data != null && lOther$data != null) {
      if (l$data.length != lOther$data.length) {
        return false;
      }
      for (int i = 0; i < l$data.length; i++) {
        final l$data$entry = l$data[i];
        final lOther$data$entry = lOther$data[i];
        if (l$data$entry != lOther$data$entry) {
          return false;
        }
      }
    } else if (l$data != lOther$data) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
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

extension UtilityExtension$Query$GetPosts$posts on Query$GetPosts$posts {
  CopyWith$Query$GetPosts$posts<Query$GetPosts$posts> get copyWith =>
      CopyWith$Query$GetPosts$posts(this, (i) => i);
}

abstract class CopyWith$Query$GetPosts$posts<TRes> {
  factory CopyWith$Query$GetPosts$posts(
    Query$GetPosts$posts instance,
    TRes Function(Query$GetPosts$posts) then,
  ) = _CopyWithImpl$Query$GetPosts$posts;

  factory CopyWith$Query$GetPosts$posts.stub(TRes res) =
      _CopyWithStubImpl$Query$GetPosts$posts;

  TRes call({
    List<Fragment$PostModel>? data,
    Query$GetPosts$posts$pageInfo? pageInfo,
    String? $__typename,
  });
  TRes data(
    Iterable<Fragment$PostModel>? Function(
      Iterable<CopyWith$Fragment$PostModel<Fragment$PostModel>>?,
    )
    _fn,
  );
  CopyWith$Query$GetPosts$posts$pageInfo<TRes> get pageInfo;
}

class _CopyWithImpl$Query$GetPosts$posts<TRes>
    implements CopyWith$Query$GetPosts$posts<TRes> {
  _CopyWithImpl$Query$GetPosts$posts(this._instance, this._then);

  final Query$GetPosts$posts _instance;

  final TRes Function(Query$GetPosts$posts) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? data = _undefined,
    Object? pageInfo = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetPosts$posts(
      data: data == _undefined
          ? _instance.data
          : (data as List<Fragment$PostModel>?),
      pageInfo: pageInfo == _undefined
          ? _instance.pageInfo
          : (pageInfo as Query$GetPosts$posts$pageInfo?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes data(
    Iterable<Fragment$PostModel>? Function(
      Iterable<CopyWith$Fragment$PostModel<Fragment$PostModel>>?,
    )
    _fn,
  ) => call(
    data: _fn(
      _instance.data?.map((e) => CopyWith$Fragment$PostModel(e, (i) => i)),
    )?.toList(),
  );

  CopyWith$Query$GetPosts$posts$pageInfo<TRes> get pageInfo {
    final local$pageInfo = _instance.pageInfo;
    return local$pageInfo == null
        ? CopyWith$Query$GetPosts$posts$pageInfo.stub(_then(_instance))
        : CopyWith$Query$GetPosts$posts$pageInfo(
            local$pageInfo,
            (e) => call(pageInfo: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetPosts$posts<TRes>
    implements CopyWith$Query$GetPosts$posts<TRes> {
  _CopyWithStubImpl$Query$GetPosts$posts(this._res);

  TRes _res;

  call({
    List<Fragment$PostModel>? data,
    Query$GetPosts$posts$pageInfo? pageInfo,
    String? $__typename,
  }) => _res;

  data(_fn) => _res;

  CopyWith$Query$GetPosts$posts$pageInfo<TRes> get pageInfo =>
      CopyWith$Query$GetPosts$posts$pageInfo.stub(_res);
}

class Query$GetPosts$posts$pageInfo {
  Query$GetPosts$posts$pageInfo({
    this.afterCursor,
    required this.count,
    required this.perPage,
    this.$__typename = 'PageAfterCursorInfo',
  });

  factory Query$GetPosts$posts$pageInfo.fromJson(Map<String, dynamic> json) {
    final l$afterCursor = json['afterCursor'];
    final l$count = json['count'];
    final l$perPage = json['perPage'];
    final l$$__typename = json['__typename'];
    return Query$GetPosts$posts$pageInfo(
      afterCursor: (l$afterCursor as String?),
      count: (l$count as num).toDouble(),
      perPage: (l$perPage as num).toDouble(),
      $__typename: (l$$__typename as String),
    );
  }

  final String? afterCursor;

  final double count;

  final double perPage;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$afterCursor = afterCursor;
    _resultData['afterCursor'] = l$afterCursor;
    final l$count = count;
    _resultData['count'] = l$count;
    final l$perPage = perPage;
    _resultData['perPage'] = l$perPage;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$afterCursor = afterCursor;
    final l$count = count;
    final l$perPage = perPage;
    final l$$__typename = $__typename;
    return Object.hashAll([l$afterCursor, l$count, l$perPage, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetPosts$posts$pageInfo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$afterCursor = afterCursor;
    final lOther$afterCursor = other.afterCursor;
    if (l$afterCursor != lOther$afterCursor) {
      return false;
    }
    final l$count = count;
    final lOther$count = other.count;
    if (l$count != lOther$count) {
      return false;
    }
    final l$perPage = perPage;
    final lOther$perPage = other.perPage;
    if (l$perPage != lOther$perPage) {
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

extension UtilityExtension$Query$GetPosts$posts$pageInfo
    on Query$GetPosts$posts$pageInfo {
  CopyWith$Query$GetPosts$posts$pageInfo<Query$GetPosts$posts$pageInfo>
  get copyWith => CopyWith$Query$GetPosts$posts$pageInfo(this, (i) => i);
}

abstract class CopyWith$Query$GetPosts$posts$pageInfo<TRes> {
  factory CopyWith$Query$GetPosts$posts$pageInfo(
    Query$GetPosts$posts$pageInfo instance,
    TRes Function(Query$GetPosts$posts$pageInfo) then,
  ) = _CopyWithImpl$Query$GetPosts$posts$pageInfo;

  factory CopyWith$Query$GetPosts$posts$pageInfo.stub(TRes res) =
      _CopyWithStubImpl$Query$GetPosts$posts$pageInfo;

  TRes call({
    String? afterCursor,
    double? count,
    double? perPage,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetPosts$posts$pageInfo<TRes>
    implements CopyWith$Query$GetPosts$posts$pageInfo<TRes> {
  _CopyWithImpl$Query$GetPosts$posts$pageInfo(this._instance, this._then);

  final Query$GetPosts$posts$pageInfo _instance;

  final TRes Function(Query$GetPosts$posts$pageInfo) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? afterCursor = _undefined,
    Object? count = _undefined,
    Object? perPage = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetPosts$posts$pageInfo(
      afterCursor: afterCursor == _undefined
          ? _instance.afterCursor
          : (afterCursor as String?),
      count: count == _undefined || count == null
          ? _instance.count
          : (count as double),
      perPage: perPage == _undefined || perPage == null
          ? _instance.perPage
          : (perPage as double),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetPosts$posts$pageInfo<TRes>
    implements CopyWith$Query$GetPosts$posts$pageInfo<TRes> {
  _CopyWithStubImpl$Query$GetPosts$posts$pageInfo(this._res);

  TRes _res;

  call({
    String? afterCursor,
    double? count,
    double? perPage,
    String? $__typename,
  }) => _res;
}
