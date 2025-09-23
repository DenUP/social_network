import '../../../../../core/graphql/fragments/user_fragments.graphql.dart';
import '../../../../../core/graphql/schema.graphql.dart';
import '../../../../post/data/graphql/fragments/post_fragments.graphql.dart';
import 'package:gql/ast.dart';

class Variables$Mutation$PostCreate {
  factory Variables$Mutation$PostCreate({
    required Input$CreatePostRequest input,
  }) => Variables$Mutation$PostCreate._({r'input': input});

  Variables$Mutation$PostCreate._(this._$data);

  factory Variables$Mutation$PostCreate.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$CreatePostRequest.fromJson(
      (l$input as Map<String, dynamic>),
    );
    return Variables$Mutation$PostCreate._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$CreatePostRequest get input =>
      (_$data['input'] as Input$CreatePostRequest);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$PostCreate<Variables$Mutation$PostCreate>
  get copyWith => CopyWith$Variables$Mutation$PostCreate(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$PostCreate ||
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

abstract class CopyWith$Variables$Mutation$PostCreate<TRes> {
  factory CopyWith$Variables$Mutation$PostCreate(
    Variables$Mutation$PostCreate instance,
    TRes Function(Variables$Mutation$PostCreate) then,
  ) = _CopyWithImpl$Variables$Mutation$PostCreate;

  factory CopyWith$Variables$Mutation$PostCreate.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$PostCreate;

  TRes call({Input$CreatePostRequest? input});
}

class _CopyWithImpl$Variables$Mutation$PostCreate<TRes>
    implements CopyWith$Variables$Mutation$PostCreate<TRes> {
  _CopyWithImpl$Variables$Mutation$PostCreate(this._instance, this._then);

  final Variables$Mutation$PostCreate _instance;

  final TRes Function(Variables$Mutation$PostCreate) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Mutation$PostCreate._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$CreatePostRequest),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$PostCreate<TRes>
    implements CopyWith$Variables$Mutation$PostCreate<TRes> {
  _CopyWithStubImpl$Variables$Mutation$PostCreate(this._res);

  TRes _res;

  call({Input$CreatePostRequest? input}) => _res;
}

class Mutation$PostCreate {
  Mutation$PostCreate({
    required this.postCreate,
    this.$__typename = 'Mutation',
  });

  factory Mutation$PostCreate.fromJson(Map<String, dynamic> json) {
    final l$postCreate = json['postCreate'];
    final l$$__typename = json['__typename'];
    return Mutation$PostCreate(
      postCreate: Fragment$PostModel.fromJson(
        (l$postCreate as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Fragment$PostModel postCreate;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$postCreate = postCreate;
    _resultData['postCreate'] = l$postCreate.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$postCreate = postCreate;
    final l$$__typename = $__typename;
    return Object.hashAll([l$postCreate, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$PostCreate || runtimeType != other.runtimeType) {
      return false;
    }
    final l$postCreate = postCreate;
    final lOther$postCreate = other.postCreate;
    if (l$postCreate != lOther$postCreate) {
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

extension UtilityExtension$Mutation$PostCreate on Mutation$PostCreate {
  CopyWith$Mutation$PostCreate<Mutation$PostCreate> get copyWith =>
      CopyWith$Mutation$PostCreate(this, (i) => i);
}

abstract class CopyWith$Mutation$PostCreate<TRes> {
  factory CopyWith$Mutation$PostCreate(
    Mutation$PostCreate instance,
    TRes Function(Mutation$PostCreate) then,
  ) = _CopyWithImpl$Mutation$PostCreate;

  factory CopyWith$Mutation$PostCreate.stub(TRes res) =
      _CopyWithStubImpl$Mutation$PostCreate;

  TRes call({Fragment$PostModel? postCreate, String? $__typename});
  CopyWith$Fragment$PostModel<TRes> get postCreate;
}

class _CopyWithImpl$Mutation$PostCreate<TRes>
    implements CopyWith$Mutation$PostCreate<TRes> {
  _CopyWithImpl$Mutation$PostCreate(this._instance, this._then);

  final Mutation$PostCreate _instance;

  final TRes Function(Mutation$PostCreate) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? postCreate = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$PostCreate(
      postCreate: postCreate == _undefined || postCreate == null
          ? _instance.postCreate
          : (postCreate as Fragment$PostModel),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Fragment$PostModel<TRes> get postCreate {
    final local$postCreate = _instance.postCreate;
    return CopyWith$Fragment$PostModel(
      local$postCreate,
      (e) => call(postCreate: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$PostCreate<TRes>
    implements CopyWith$Mutation$PostCreate<TRes> {
  _CopyWithStubImpl$Mutation$PostCreate(this._res);

  TRes _res;

  call({Fragment$PostModel? postCreate, String? $__typename}) => _res;

  CopyWith$Fragment$PostModel<TRes> get postCreate =>
      CopyWith$Fragment$PostModel.stub(_res);
}

const documentNodeMutationPostCreate = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'PostCreate'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'CreatePostRequest'),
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
            name: NameNode(value: 'postCreate'),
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
