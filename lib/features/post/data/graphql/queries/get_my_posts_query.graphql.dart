import '../../../../../core/graphql/fragments/user_fragments.graphql.dart';
import '../../../../../core/graphql/schema.graphql.dart';
import '../fragments/post_fragments.graphql.dart';
import 'package:gql/ast.dart';

class Variables$Query$GetMyPost {
  factory Variables$Query$GetMyPost({
    required Input$FindMyPostsRequest input,
  }) => Variables$Query$GetMyPost._({r'input': input});

  Variables$Query$GetMyPost._(this._$data);

  factory Variables$Query$GetMyPost.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$FindMyPostsRequest.fromJson(
      (l$input as Map<String, dynamic>),
    );
    return Variables$Query$GetMyPost._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$FindMyPostsRequest get input =>
      (_$data['input'] as Input$FindMyPostsRequest);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Query$GetMyPost<Variables$Query$GetMyPost> get copyWith =>
      CopyWith$Variables$Query$GetMyPost(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetMyPost ||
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

abstract class CopyWith$Variables$Query$GetMyPost<TRes> {
  factory CopyWith$Variables$Query$GetMyPost(
    Variables$Query$GetMyPost instance,
    TRes Function(Variables$Query$GetMyPost) then,
  ) = _CopyWithImpl$Variables$Query$GetMyPost;

  factory CopyWith$Variables$Query$GetMyPost.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$GetMyPost;

  TRes call({Input$FindMyPostsRequest? input});
}

class _CopyWithImpl$Variables$Query$GetMyPost<TRes>
    implements CopyWith$Variables$Query$GetMyPost<TRes> {
  _CopyWithImpl$Variables$Query$GetMyPost(this._instance, this._then);

  final Variables$Query$GetMyPost _instance;

  final TRes Function(Variables$Query$GetMyPost) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Query$GetMyPost._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$FindMyPostsRequest),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$GetMyPost<TRes>
    implements CopyWith$Variables$Query$GetMyPost<TRes> {
  _CopyWithStubImpl$Variables$Query$GetMyPost(this._res);

  TRes _res;

  call({Input$FindMyPostsRequest? input}) => _res;
}

class Query$GetMyPost {
  Query$GetMyPost({required this.myPosts, this.$__typename = 'Query'});

  factory Query$GetMyPost.fromJson(Map<String, dynamic> json) {
    final l$myPosts = json['myPosts'];
    final l$$__typename = json['__typename'];
    return Query$GetMyPost(
      myPosts: Query$GetMyPost$myPosts.fromJson(
        (l$myPosts as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$GetMyPost$myPosts myPosts;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$myPosts = myPosts;
    _resultData['myPosts'] = l$myPosts.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$myPosts = myPosts;
    final l$$__typename = $__typename;
    return Object.hashAll([l$myPosts, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetMyPost || runtimeType != other.runtimeType) {
      return false;
    }
    final l$myPosts = myPosts;
    final lOther$myPosts = other.myPosts;
    if (l$myPosts != lOther$myPosts) {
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

extension UtilityExtension$Query$GetMyPost on Query$GetMyPost {
  CopyWith$Query$GetMyPost<Query$GetMyPost> get copyWith =>
      CopyWith$Query$GetMyPost(this, (i) => i);
}

abstract class CopyWith$Query$GetMyPost<TRes> {
  factory CopyWith$Query$GetMyPost(
    Query$GetMyPost instance,
    TRes Function(Query$GetMyPost) then,
  ) = _CopyWithImpl$Query$GetMyPost;

  factory CopyWith$Query$GetMyPost.stub(TRes res) =
      _CopyWithStubImpl$Query$GetMyPost;

  TRes call({Query$GetMyPost$myPosts? myPosts, String? $__typename});
  CopyWith$Query$GetMyPost$myPosts<TRes> get myPosts;
}

class _CopyWithImpl$Query$GetMyPost<TRes>
    implements CopyWith$Query$GetMyPost<TRes> {
  _CopyWithImpl$Query$GetMyPost(this._instance, this._then);

  final Query$GetMyPost _instance;

  final TRes Function(Query$GetMyPost) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? myPosts = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Query$GetMyPost(
          myPosts: myPosts == _undefined || myPosts == null
              ? _instance.myPosts
              : (myPosts as Query$GetMyPost$myPosts),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );

  CopyWith$Query$GetMyPost$myPosts<TRes> get myPosts {
    final local$myPosts = _instance.myPosts;
    return CopyWith$Query$GetMyPost$myPosts(
      local$myPosts,
      (e) => call(myPosts: e),
    );
  }
}

class _CopyWithStubImpl$Query$GetMyPost<TRes>
    implements CopyWith$Query$GetMyPost<TRes> {
  _CopyWithStubImpl$Query$GetMyPost(this._res);

  TRes _res;

  call({Query$GetMyPost$myPosts? myPosts, String? $__typename}) => _res;

  CopyWith$Query$GetMyPost$myPosts<TRes> get myPosts =>
      CopyWith$Query$GetMyPost$myPosts.stub(_res);
}

const documentNodeQueryGetMyPost = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetMyPost'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'FindMyPostsRequest'),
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
            name: NameNode(value: 'myPosts'),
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

class Query$GetMyPost$myPosts {
  Query$GetMyPost$myPosts({
    this.data,
    this.pageInfo,
    this.$__typename = 'FindMyPostsPaginationResponse',
  });

  factory Query$GetMyPost$myPosts.fromJson(Map<String, dynamic> json) {
    final l$data = json['data'];
    final l$pageInfo = json['pageInfo'];
    final l$$__typename = json['__typename'];
    return Query$GetMyPost$myPosts(
      data: (l$data as List<dynamic>?)
          ?.map((e) => Fragment$PostModel.fromJson((e as Map<String, dynamic>)))
          .toList(),
      pageInfo: l$pageInfo == null
          ? null
          : Query$GetMyPost$myPosts$pageInfo.fromJson(
              (l$pageInfo as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Fragment$PostModel>? data;

  final Query$GetMyPost$myPosts$pageInfo? pageInfo;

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
    if (other is! Query$GetMyPost$myPosts || runtimeType != other.runtimeType) {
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

extension UtilityExtension$Query$GetMyPost$myPosts on Query$GetMyPost$myPosts {
  CopyWith$Query$GetMyPost$myPosts<Query$GetMyPost$myPosts> get copyWith =>
      CopyWith$Query$GetMyPost$myPosts(this, (i) => i);
}

abstract class CopyWith$Query$GetMyPost$myPosts<TRes> {
  factory CopyWith$Query$GetMyPost$myPosts(
    Query$GetMyPost$myPosts instance,
    TRes Function(Query$GetMyPost$myPosts) then,
  ) = _CopyWithImpl$Query$GetMyPost$myPosts;

  factory CopyWith$Query$GetMyPost$myPosts.stub(TRes res) =
      _CopyWithStubImpl$Query$GetMyPost$myPosts;

  TRes call({
    List<Fragment$PostModel>? data,
    Query$GetMyPost$myPosts$pageInfo? pageInfo,
    String? $__typename,
  });
  TRes data(
    Iterable<Fragment$PostModel>? Function(
      Iterable<CopyWith$Fragment$PostModel<Fragment$PostModel>>?,
    )
    _fn,
  );
  CopyWith$Query$GetMyPost$myPosts$pageInfo<TRes> get pageInfo;
}

class _CopyWithImpl$Query$GetMyPost$myPosts<TRes>
    implements CopyWith$Query$GetMyPost$myPosts<TRes> {
  _CopyWithImpl$Query$GetMyPost$myPosts(this._instance, this._then);

  final Query$GetMyPost$myPosts _instance;

  final TRes Function(Query$GetMyPost$myPosts) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? data = _undefined,
    Object? pageInfo = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetMyPost$myPosts(
      data: data == _undefined
          ? _instance.data
          : (data as List<Fragment$PostModel>?),
      pageInfo: pageInfo == _undefined
          ? _instance.pageInfo
          : (pageInfo as Query$GetMyPost$myPosts$pageInfo?),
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

  CopyWith$Query$GetMyPost$myPosts$pageInfo<TRes> get pageInfo {
    final local$pageInfo = _instance.pageInfo;
    return local$pageInfo == null
        ? CopyWith$Query$GetMyPost$myPosts$pageInfo.stub(_then(_instance))
        : CopyWith$Query$GetMyPost$myPosts$pageInfo(
            local$pageInfo,
            (e) => call(pageInfo: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetMyPost$myPosts<TRes>
    implements CopyWith$Query$GetMyPost$myPosts<TRes> {
  _CopyWithStubImpl$Query$GetMyPost$myPosts(this._res);

  TRes _res;

  call({
    List<Fragment$PostModel>? data,
    Query$GetMyPost$myPosts$pageInfo? pageInfo,
    String? $__typename,
  }) => _res;

  data(_fn) => _res;

  CopyWith$Query$GetMyPost$myPosts$pageInfo<TRes> get pageInfo =>
      CopyWith$Query$GetMyPost$myPosts$pageInfo.stub(_res);
}

class Query$GetMyPost$myPosts$pageInfo {
  Query$GetMyPost$myPosts$pageInfo({
    this.afterCursor,
    required this.count,
    required this.perPage,
    this.$__typename = 'PageAfterCursorInfo',
  });

  factory Query$GetMyPost$myPosts$pageInfo.fromJson(Map<String, dynamic> json) {
    final l$afterCursor = json['afterCursor'];
    final l$count = json['count'];
    final l$perPage = json['perPage'];
    final l$$__typename = json['__typename'];
    return Query$GetMyPost$myPosts$pageInfo(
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
    if (other is! Query$GetMyPost$myPosts$pageInfo ||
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

extension UtilityExtension$Query$GetMyPost$myPosts$pageInfo
    on Query$GetMyPost$myPosts$pageInfo {
  CopyWith$Query$GetMyPost$myPosts$pageInfo<Query$GetMyPost$myPosts$pageInfo>
  get copyWith => CopyWith$Query$GetMyPost$myPosts$pageInfo(this, (i) => i);
}

abstract class CopyWith$Query$GetMyPost$myPosts$pageInfo<TRes> {
  factory CopyWith$Query$GetMyPost$myPosts$pageInfo(
    Query$GetMyPost$myPosts$pageInfo instance,
    TRes Function(Query$GetMyPost$myPosts$pageInfo) then,
  ) = _CopyWithImpl$Query$GetMyPost$myPosts$pageInfo;

  factory CopyWith$Query$GetMyPost$myPosts$pageInfo.stub(TRes res) =
      _CopyWithStubImpl$Query$GetMyPost$myPosts$pageInfo;

  TRes call({
    String? afterCursor,
    double? count,
    double? perPage,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetMyPost$myPosts$pageInfo<TRes>
    implements CopyWith$Query$GetMyPost$myPosts$pageInfo<TRes> {
  _CopyWithImpl$Query$GetMyPost$myPosts$pageInfo(this._instance, this._then);

  final Query$GetMyPost$myPosts$pageInfo _instance;

  final TRes Function(Query$GetMyPost$myPosts$pageInfo) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? afterCursor = _undefined,
    Object? count = _undefined,
    Object? perPage = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetMyPost$myPosts$pageInfo(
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

class _CopyWithStubImpl$Query$GetMyPost$myPosts$pageInfo<TRes>
    implements CopyWith$Query$GetMyPost$myPosts$pageInfo<TRes> {
  _CopyWithStubImpl$Query$GetMyPost$myPosts$pageInfo(this._res);

  TRes _res;

  call({
    String? afterCursor,
    double? count,
    double? perPage,
    String? $__typename,
  }) => _res;
}
