import '../../../../../core/graphql/fragments/user_fragments.graphql.dart';
import '../../../../../core/graphql/schema.graphql.dart';
import '../fragments/post_fragments.graphql.dart';
import 'package:gql/ast.dart';

class Variables$Mutation$PostLike {
  factory Variables$Mutation$PostLike({required Input$PostIdRequest input}) =>
      Variables$Mutation$PostLike._({r'input': input});

  Variables$Mutation$PostLike._(this._$data);

  factory Variables$Mutation$PostLike.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$PostIdRequest.fromJson(
      (l$input as Map<String, dynamic>),
    );
    return Variables$Mutation$PostLike._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$PostIdRequest get input => (_$data['input'] as Input$PostIdRequest);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$PostLike<Variables$Mutation$PostLike>
  get copyWith => CopyWith$Variables$Mutation$PostLike(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$PostLike ||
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

abstract class CopyWith$Variables$Mutation$PostLike<TRes> {
  factory CopyWith$Variables$Mutation$PostLike(
    Variables$Mutation$PostLike instance,
    TRes Function(Variables$Mutation$PostLike) then,
  ) = _CopyWithImpl$Variables$Mutation$PostLike;

  factory CopyWith$Variables$Mutation$PostLike.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$PostLike;

  TRes call({Input$PostIdRequest? input});
}

class _CopyWithImpl$Variables$Mutation$PostLike<TRes>
    implements CopyWith$Variables$Mutation$PostLike<TRes> {
  _CopyWithImpl$Variables$Mutation$PostLike(this._instance, this._then);

  final Variables$Mutation$PostLike _instance;

  final TRes Function(Variables$Mutation$PostLike) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Mutation$PostLike._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$PostIdRequest),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$PostLike<TRes>
    implements CopyWith$Variables$Mutation$PostLike<TRes> {
  _CopyWithStubImpl$Variables$Mutation$PostLike(this._res);

  TRes _res;

  call({Input$PostIdRequest? input}) => _res;
}

class Mutation$PostLike {
  Mutation$PostLike({required this.postLike, this.$__typename = 'Mutation'});

  factory Mutation$PostLike.fromJson(Map<String, dynamic> json) {
    final l$postLike = json['postLike'];
    final l$$__typename = json['__typename'];
    return Mutation$PostLike(
      postLike: Fragment$PostModel.fromJson(
        (l$postLike as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Fragment$PostModel postLike;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$postLike = postLike;
    _resultData['postLike'] = l$postLike.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$postLike = postLike;
    final l$$__typename = $__typename;
    return Object.hashAll([l$postLike, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$PostLike || runtimeType != other.runtimeType) {
      return false;
    }
    final l$postLike = postLike;
    final lOther$postLike = other.postLike;
    if (l$postLike != lOther$postLike) {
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

extension UtilityExtension$Mutation$PostLike on Mutation$PostLike {
  CopyWith$Mutation$PostLike<Mutation$PostLike> get copyWith =>
      CopyWith$Mutation$PostLike(this, (i) => i);
}

abstract class CopyWith$Mutation$PostLike<TRes> {
  factory CopyWith$Mutation$PostLike(
    Mutation$PostLike instance,
    TRes Function(Mutation$PostLike) then,
  ) = _CopyWithImpl$Mutation$PostLike;

  factory CopyWith$Mutation$PostLike.stub(TRes res) =
      _CopyWithStubImpl$Mutation$PostLike;

  TRes call({Fragment$PostModel? postLike, String? $__typename});
  CopyWith$Fragment$PostModel<TRes> get postLike;
}

class _CopyWithImpl$Mutation$PostLike<TRes>
    implements CopyWith$Mutation$PostLike<TRes> {
  _CopyWithImpl$Mutation$PostLike(this._instance, this._then);

  final Mutation$PostLike _instance;

  final TRes Function(Mutation$PostLike) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? postLike = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$PostLike(
      postLike: postLike == _undefined || postLike == null
          ? _instance.postLike
          : (postLike as Fragment$PostModel),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Fragment$PostModel<TRes> get postLike {
    final local$postLike = _instance.postLike;
    return CopyWith$Fragment$PostModel(
      local$postLike,
      (e) => call(postLike: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$PostLike<TRes>
    implements CopyWith$Mutation$PostLike<TRes> {
  _CopyWithStubImpl$Mutation$PostLike(this._res);

  TRes _res;

  call({Fragment$PostModel? postLike, String? $__typename}) => _res;

  CopyWith$Fragment$PostModel<TRes> get postLike =>
      CopyWith$Fragment$PostModel.stub(_res);
}

const documentNodeMutationPostLike = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'PostLike'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'PostIdRequest'),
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
            name: NameNode(value: 'postLike'),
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
