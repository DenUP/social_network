import '../../../../../core/graphql/fragments/user_fragments.graphql.dart';
import '../../../../../core/graphql/schema.graphql.dart';
import '../fragments/post_fragments.graphql.dart';
import 'package:gql/ast.dart';

class Variables$Mutation$PostUnlike {
  factory Variables$Mutation$PostUnlike({required Input$PostIdRequest input}) =>
      Variables$Mutation$PostUnlike._({r'input': input});

  Variables$Mutation$PostUnlike._(this._$data);

  factory Variables$Mutation$PostUnlike.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$PostIdRequest.fromJson(
      (l$input as Map<String, dynamic>),
    );
    return Variables$Mutation$PostUnlike._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$PostIdRequest get input => (_$data['input'] as Input$PostIdRequest);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$PostUnlike<Variables$Mutation$PostUnlike>
  get copyWith => CopyWith$Variables$Mutation$PostUnlike(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$PostUnlike ||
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

abstract class CopyWith$Variables$Mutation$PostUnlike<TRes> {
  factory CopyWith$Variables$Mutation$PostUnlike(
    Variables$Mutation$PostUnlike instance,
    TRes Function(Variables$Mutation$PostUnlike) then,
  ) = _CopyWithImpl$Variables$Mutation$PostUnlike;

  factory CopyWith$Variables$Mutation$PostUnlike.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$PostUnlike;

  TRes call({Input$PostIdRequest? input});
}

class _CopyWithImpl$Variables$Mutation$PostUnlike<TRes>
    implements CopyWith$Variables$Mutation$PostUnlike<TRes> {
  _CopyWithImpl$Variables$Mutation$PostUnlike(this._instance, this._then);

  final Variables$Mutation$PostUnlike _instance;

  final TRes Function(Variables$Mutation$PostUnlike) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Mutation$PostUnlike._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$PostIdRequest),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$PostUnlike<TRes>
    implements CopyWith$Variables$Mutation$PostUnlike<TRes> {
  _CopyWithStubImpl$Variables$Mutation$PostUnlike(this._res);

  TRes _res;

  call({Input$PostIdRequest? input}) => _res;
}

class Mutation$PostUnlike {
  Mutation$PostUnlike({
    required this.postUnlike,
    this.$__typename = 'Mutation',
  });

  factory Mutation$PostUnlike.fromJson(Map<String, dynamic> json) {
    final l$postUnlike = json['postUnlike'];
    final l$$__typename = json['__typename'];
    return Mutation$PostUnlike(
      postUnlike: Fragment$PostModel.fromJson(
        (l$postUnlike as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Fragment$PostModel postUnlike;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$postUnlike = postUnlike;
    _resultData['postUnlike'] = l$postUnlike.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$postUnlike = postUnlike;
    final l$$__typename = $__typename;
    return Object.hashAll([l$postUnlike, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$PostUnlike || runtimeType != other.runtimeType) {
      return false;
    }
    final l$postUnlike = postUnlike;
    final lOther$postUnlike = other.postUnlike;
    if (l$postUnlike != lOther$postUnlike) {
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

extension UtilityExtension$Mutation$PostUnlike on Mutation$PostUnlike {
  CopyWith$Mutation$PostUnlike<Mutation$PostUnlike> get copyWith =>
      CopyWith$Mutation$PostUnlike(this, (i) => i);
}

abstract class CopyWith$Mutation$PostUnlike<TRes> {
  factory CopyWith$Mutation$PostUnlike(
    Mutation$PostUnlike instance,
    TRes Function(Mutation$PostUnlike) then,
  ) = _CopyWithImpl$Mutation$PostUnlike;

  factory CopyWith$Mutation$PostUnlike.stub(TRes res) =
      _CopyWithStubImpl$Mutation$PostUnlike;

  TRes call({Fragment$PostModel? postUnlike, String? $__typename});
  CopyWith$Fragment$PostModel<TRes> get postUnlike;
}

class _CopyWithImpl$Mutation$PostUnlike<TRes>
    implements CopyWith$Mutation$PostUnlike<TRes> {
  _CopyWithImpl$Mutation$PostUnlike(this._instance, this._then);

  final Mutation$PostUnlike _instance;

  final TRes Function(Mutation$PostUnlike) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? postUnlike = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$PostUnlike(
      postUnlike: postUnlike == _undefined || postUnlike == null
          ? _instance.postUnlike
          : (postUnlike as Fragment$PostModel),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Fragment$PostModel<TRes> get postUnlike {
    final local$postUnlike = _instance.postUnlike;
    return CopyWith$Fragment$PostModel(
      local$postUnlike,
      (e) => call(postUnlike: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$PostUnlike<TRes>
    implements CopyWith$Mutation$PostUnlike<TRes> {
  _CopyWithStubImpl$Mutation$PostUnlike(this._res);

  TRes _res;

  call({Fragment$PostModel? postUnlike, String? $__typename}) => _res;

  CopyWith$Fragment$PostModel<TRes> get postUnlike =>
      CopyWith$Fragment$PostModel.stub(_res);
}

const documentNodeMutationPostUnlike = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'PostUnlike'),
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
            name: NameNode(value: 'postUnlike'),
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
