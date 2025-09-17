import '../../../../../core/graphql/fragments/user_fragments.graphql.dart';
import '../../../../../core/graphql/schema.graphql.dart';
import '../fragments/post_fragments.graphql.dart';
import 'package:gql/ast.dart';

class Variables$Query$GetFavouritePosts {
  factory Variables$Query$GetFavouritePosts({
    required Input$FindFavouritePostsRequest input,
  }) => Variables$Query$GetFavouritePosts._({r'input': input});

  Variables$Query$GetFavouritePosts._(this._$data);

  factory Variables$Query$GetFavouritePosts.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$FindFavouritePostsRequest.fromJson(
      (l$input as Map<String, dynamic>),
    );
    return Variables$Query$GetFavouritePosts._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$FindFavouritePostsRequest get input =>
      (_$data['input'] as Input$FindFavouritePostsRequest);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Query$GetFavouritePosts<Variables$Query$GetFavouritePosts>
  get copyWith => CopyWith$Variables$Query$GetFavouritePosts(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetFavouritePosts ||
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

abstract class CopyWith$Variables$Query$GetFavouritePosts<TRes> {
  factory CopyWith$Variables$Query$GetFavouritePosts(
    Variables$Query$GetFavouritePosts instance,
    TRes Function(Variables$Query$GetFavouritePosts) then,
  ) = _CopyWithImpl$Variables$Query$GetFavouritePosts;

  factory CopyWith$Variables$Query$GetFavouritePosts.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$GetFavouritePosts;

  TRes call({Input$FindFavouritePostsRequest? input});
}

class _CopyWithImpl$Variables$Query$GetFavouritePosts<TRes>
    implements CopyWith$Variables$Query$GetFavouritePosts<TRes> {
  _CopyWithImpl$Variables$Query$GetFavouritePosts(this._instance, this._then);

  final Variables$Query$GetFavouritePosts _instance;

  final TRes Function(Variables$Query$GetFavouritePosts) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Query$GetFavouritePosts._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$FindFavouritePostsRequest),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$GetFavouritePosts<TRes>
    implements CopyWith$Variables$Query$GetFavouritePosts<TRes> {
  _CopyWithStubImpl$Variables$Query$GetFavouritePosts(this._res);

  TRes _res;

  call({Input$FindFavouritePostsRequest? input}) => _res;
}

class Query$GetFavouritePosts {
  Query$GetFavouritePosts({
    required this.favouritePosts,
    this.$__typename = 'Query',
  });

  factory Query$GetFavouritePosts.fromJson(Map<String, dynamic> json) {
    final l$favouritePosts = json['favouritePosts'];
    final l$$__typename = json['__typename'];
    return Query$GetFavouritePosts(
      favouritePosts: Query$GetFavouritePosts$favouritePosts.fromJson(
        (l$favouritePosts as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$GetFavouritePosts$favouritePosts favouritePosts;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$favouritePosts = favouritePosts;
    _resultData['favouritePosts'] = l$favouritePosts.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$favouritePosts = favouritePosts;
    final l$$__typename = $__typename;
    return Object.hashAll([l$favouritePosts, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetFavouritePosts || runtimeType != other.runtimeType) {
      return false;
    }
    final l$favouritePosts = favouritePosts;
    final lOther$favouritePosts = other.favouritePosts;
    if (l$favouritePosts != lOther$favouritePosts) {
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

extension UtilityExtension$Query$GetFavouritePosts on Query$GetFavouritePosts {
  CopyWith$Query$GetFavouritePosts<Query$GetFavouritePosts> get copyWith =>
      CopyWith$Query$GetFavouritePosts(this, (i) => i);
}

abstract class CopyWith$Query$GetFavouritePosts<TRes> {
  factory CopyWith$Query$GetFavouritePosts(
    Query$GetFavouritePosts instance,
    TRes Function(Query$GetFavouritePosts) then,
  ) = _CopyWithImpl$Query$GetFavouritePosts;

  factory CopyWith$Query$GetFavouritePosts.stub(TRes res) =
      _CopyWithStubImpl$Query$GetFavouritePosts;

  TRes call({
    Query$GetFavouritePosts$favouritePosts? favouritePosts,
    String? $__typename,
  });
  CopyWith$Query$GetFavouritePosts$favouritePosts<TRes> get favouritePosts;
}

class _CopyWithImpl$Query$GetFavouritePosts<TRes>
    implements CopyWith$Query$GetFavouritePosts<TRes> {
  _CopyWithImpl$Query$GetFavouritePosts(this._instance, this._then);

  final Query$GetFavouritePosts _instance;

  final TRes Function(Query$GetFavouritePosts) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? favouritePosts = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetFavouritePosts(
      favouritePosts: favouritePosts == _undefined || favouritePosts == null
          ? _instance.favouritePosts
          : (favouritePosts as Query$GetFavouritePosts$favouritePosts),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetFavouritePosts$favouritePosts<TRes> get favouritePosts {
    final local$favouritePosts = _instance.favouritePosts;
    return CopyWith$Query$GetFavouritePosts$favouritePosts(
      local$favouritePosts,
      (e) => call(favouritePosts: e),
    );
  }
}

class _CopyWithStubImpl$Query$GetFavouritePosts<TRes>
    implements CopyWith$Query$GetFavouritePosts<TRes> {
  _CopyWithStubImpl$Query$GetFavouritePosts(this._res);

  TRes _res;

  call({
    Query$GetFavouritePosts$favouritePosts? favouritePosts,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetFavouritePosts$favouritePosts<TRes> get favouritePosts =>
      CopyWith$Query$GetFavouritePosts$favouritePosts.stub(_res);
}

const documentNodeQueryGetFavouritePosts = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetFavouritePosts'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'FindFavouritePostsRequest'),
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
            name: NameNode(value: 'favouritePosts'),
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

class Query$GetFavouritePosts$favouritePosts {
  Query$GetFavouritePosts$favouritePosts({
    this.data,
    this.pageInfo,
    this.$__typename = 'FindFavouritePostsPaginationResponse',
  });

  factory Query$GetFavouritePosts$favouritePosts.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$data = json['data'];
    final l$pageInfo = json['pageInfo'];
    final l$$__typename = json['__typename'];
    return Query$GetFavouritePosts$favouritePosts(
      data: (l$data as List<dynamic>?)
          ?.map((e) => Fragment$PostModel.fromJson((e as Map<String, dynamic>)))
          .toList(),
      pageInfo: l$pageInfo == null
          ? null
          : Query$GetFavouritePosts$favouritePosts$pageInfo.fromJson(
              (l$pageInfo as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Fragment$PostModel>? data;

  final Query$GetFavouritePosts$favouritePosts$pageInfo? pageInfo;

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
    if (other is! Query$GetFavouritePosts$favouritePosts ||
        runtimeType != other.runtimeType) {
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

extension UtilityExtension$Query$GetFavouritePosts$favouritePosts
    on Query$GetFavouritePosts$favouritePosts {
  CopyWith$Query$GetFavouritePosts$favouritePosts<
    Query$GetFavouritePosts$favouritePosts
  >
  get copyWith =>
      CopyWith$Query$GetFavouritePosts$favouritePosts(this, (i) => i);
}

abstract class CopyWith$Query$GetFavouritePosts$favouritePosts<TRes> {
  factory CopyWith$Query$GetFavouritePosts$favouritePosts(
    Query$GetFavouritePosts$favouritePosts instance,
    TRes Function(Query$GetFavouritePosts$favouritePosts) then,
  ) = _CopyWithImpl$Query$GetFavouritePosts$favouritePosts;

  factory CopyWith$Query$GetFavouritePosts$favouritePosts.stub(TRes res) =
      _CopyWithStubImpl$Query$GetFavouritePosts$favouritePosts;

  TRes call({
    List<Fragment$PostModel>? data,
    Query$GetFavouritePosts$favouritePosts$pageInfo? pageInfo,
    String? $__typename,
  });
  TRes data(
    Iterable<Fragment$PostModel>? Function(
      Iterable<CopyWith$Fragment$PostModel<Fragment$PostModel>>?,
    )
    _fn,
  );
  CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo<TRes> get pageInfo;
}

class _CopyWithImpl$Query$GetFavouritePosts$favouritePosts<TRes>
    implements CopyWith$Query$GetFavouritePosts$favouritePosts<TRes> {
  _CopyWithImpl$Query$GetFavouritePosts$favouritePosts(
    this._instance,
    this._then,
  );

  final Query$GetFavouritePosts$favouritePosts _instance;

  final TRes Function(Query$GetFavouritePosts$favouritePosts) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? data = _undefined,
    Object? pageInfo = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetFavouritePosts$favouritePosts(
      data: data == _undefined
          ? _instance.data
          : (data as List<Fragment$PostModel>?),
      pageInfo: pageInfo == _undefined
          ? _instance.pageInfo
          : (pageInfo as Query$GetFavouritePosts$favouritePosts$pageInfo?),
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

  CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo<TRes> get pageInfo {
    final local$pageInfo = _instance.pageInfo;
    return local$pageInfo == null
        ? CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo(
            local$pageInfo,
            (e) => call(pageInfo: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetFavouritePosts$favouritePosts<TRes>
    implements CopyWith$Query$GetFavouritePosts$favouritePosts<TRes> {
  _CopyWithStubImpl$Query$GetFavouritePosts$favouritePosts(this._res);

  TRes _res;

  call({
    List<Fragment$PostModel>? data,
    Query$GetFavouritePosts$favouritePosts$pageInfo? pageInfo,
    String? $__typename,
  }) => _res;

  data(_fn) => _res;

  CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo<TRes> get pageInfo =>
      CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo.stub(_res);
}

class Query$GetFavouritePosts$favouritePosts$pageInfo {
  Query$GetFavouritePosts$favouritePosts$pageInfo({
    this.afterCursor,
    required this.count,
    required this.perPage,
    this.$__typename = 'PageAfterCursorInfo',
  });

  factory Query$GetFavouritePosts$favouritePosts$pageInfo.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$afterCursor = json['afterCursor'];
    final l$count = json['count'];
    final l$perPage = json['perPage'];
    final l$$__typename = json['__typename'];
    return Query$GetFavouritePosts$favouritePosts$pageInfo(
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
    if (other is! Query$GetFavouritePosts$favouritePosts$pageInfo ||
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

extension UtilityExtension$Query$GetFavouritePosts$favouritePosts$pageInfo
    on Query$GetFavouritePosts$favouritePosts$pageInfo {
  CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo<
    Query$GetFavouritePosts$favouritePosts$pageInfo
  >
  get copyWith =>
      CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo(this, (i) => i);
}

abstract class CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo<TRes> {
  factory CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo(
    Query$GetFavouritePosts$favouritePosts$pageInfo instance,
    TRes Function(Query$GetFavouritePosts$favouritePosts$pageInfo) then,
  ) = _CopyWithImpl$Query$GetFavouritePosts$favouritePosts$pageInfo;

  factory CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetFavouritePosts$favouritePosts$pageInfo;

  TRes call({
    String? afterCursor,
    double? count,
    double? perPage,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetFavouritePosts$favouritePosts$pageInfo<TRes>
    implements CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo<TRes> {
  _CopyWithImpl$Query$GetFavouritePosts$favouritePosts$pageInfo(
    this._instance,
    this._then,
  );

  final Query$GetFavouritePosts$favouritePosts$pageInfo _instance;

  final TRes Function(Query$GetFavouritePosts$favouritePosts$pageInfo) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? afterCursor = _undefined,
    Object? count = _undefined,
    Object? perPage = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetFavouritePosts$favouritePosts$pageInfo(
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

class _CopyWithStubImpl$Query$GetFavouritePosts$favouritePosts$pageInfo<TRes>
    implements CopyWith$Query$GetFavouritePosts$favouritePosts$pageInfo<TRes> {
  _CopyWithStubImpl$Query$GetFavouritePosts$favouritePosts$pageInfo(this._res);

  TRes _res;

  call({
    String? afterCursor,
    double? count,
    double? perPage,
    String? $__typename,
  }) => _res;
}
