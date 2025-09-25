import '../../../../../core/graphql/schema.graphql.dart';
import 'package:gql/ast.dart';

class Variables$Mutation$PostDelete {
  factory Variables$Mutation$PostDelete({required Input$PostIdRequest input}) =>
      Variables$Mutation$PostDelete._({r'input': input});

  Variables$Mutation$PostDelete._(this._$data);

  factory Variables$Mutation$PostDelete.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$PostIdRequest.fromJson(
      (l$input as Map<String, dynamic>),
    );
    return Variables$Mutation$PostDelete._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$PostIdRequest get input => (_$data['input'] as Input$PostIdRequest);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$PostDelete<Variables$Mutation$PostDelete>
  get copyWith => CopyWith$Variables$Mutation$PostDelete(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$PostDelete ||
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

abstract class CopyWith$Variables$Mutation$PostDelete<TRes> {
  factory CopyWith$Variables$Mutation$PostDelete(
    Variables$Mutation$PostDelete instance,
    TRes Function(Variables$Mutation$PostDelete) then,
  ) = _CopyWithImpl$Variables$Mutation$PostDelete;

  factory CopyWith$Variables$Mutation$PostDelete.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$PostDelete;

  TRes call({Input$PostIdRequest? input});
}

class _CopyWithImpl$Variables$Mutation$PostDelete<TRes>
    implements CopyWith$Variables$Mutation$PostDelete<TRes> {
  _CopyWithImpl$Variables$Mutation$PostDelete(this._instance, this._then);

  final Variables$Mutation$PostDelete _instance;

  final TRes Function(Variables$Mutation$PostDelete) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Mutation$PostDelete._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$PostIdRequest),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$PostDelete<TRes>
    implements CopyWith$Variables$Mutation$PostDelete<TRes> {
  _CopyWithStubImpl$Variables$Mutation$PostDelete(this._res);

  TRes _res;

  call({Input$PostIdRequest? input}) => _res;
}

class Mutation$PostDelete {
  Mutation$PostDelete({
    required this.postDelete,
    this.$__typename = 'Mutation',
  });

  factory Mutation$PostDelete.fromJson(Map<String, dynamic> json) {
    final l$postDelete = json['postDelete'];
    final l$$__typename = json['__typename'];
    return Mutation$PostDelete(
      postDelete: Mutation$PostDelete$postDelete.fromJson(
        (l$postDelete as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$PostDelete$postDelete postDelete;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$postDelete = postDelete;
    _resultData['postDelete'] = l$postDelete.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$postDelete = postDelete;
    final l$$__typename = $__typename;
    return Object.hashAll([l$postDelete, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$PostDelete || runtimeType != other.runtimeType) {
      return false;
    }
    final l$postDelete = postDelete;
    final lOther$postDelete = other.postDelete;
    if (l$postDelete != lOther$postDelete) {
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

extension UtilityExtension$Mutation$PostDelete on Mutation$PostDelete {
  CopyWith$Mutation$PostDelete<Mutation$PostDelete> get copyWith =>
      CopyWith$Mutation$PostDelete(this, (i) => i);
}

abstract class CopyWith$Mutation$PostDelete<TRes> {
  factory CopyWith$Mutation$PostDelete(
    Mutation$PostDelete instance,
    TRes Function(Mutation$PostDelete) then,
  ) = _CopyWithImpl$Mutation$PostDelete;

  factory CopyWith$Mutation$PostDelete.stub(TRes res) =
      _CopyWithStubImpl$Mutation$PostDelete;

  TRes call({Mutation$PostDelete$postDelete? postDelete, String? $__typename});
  CopyWith$Mutation$PostDelete$postDelete<TRes> get postDelete;
}

class _CopyWithImpl$Mutation$PostDelete<TRes>
    implements CopyWith$Mutation$PostDelete<TRes> {
  _CopyWithImpl$Mutation$PostDelete(this._instance, this._then);

  final Mutation$PostDelete _instance;

  final TRes Function(Mutation$PostDelete) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? postDelete = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$PostDelete(
      postDelete: postDelete == _undefined || postDelete == null
          ? _instance.postDelete
          : (postDelete as Mutation$PostDelete$postDelete),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$PostDelete$postDelete<TRes> get postDelete {
    final local$postDelete = _instance.postDelete;
    return CopyWith$Mutation$PostDelete$postDelete(
      local$postDelete,
      (e) => call(postDelete: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$PostDelete<TRes>
    implements CopyWith$Mutation$PostDelete<TRes> {
  _CopyWithStubImpl$Mutation$PostDelete(this._res);

  TRes _res;

  call({Mutation$PostDelete$postDelete? postDelete, String? $__typename}) =>
      _res;

  CopyWith$Mutation$PostDelete$postDelete<TRes> get postDelete =>
      CopyWith$Mutation$PostDelete$postDelete.stub(_res);
}

const documentNodeMutationPostDelete = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'PostDelete'),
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
            name: NameNode(value: 'postDelete'),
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
                  name: NameNode(value: 'id'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'ok'),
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
  ],
);

class Mutation$PostDelete$postDelete {
  Mutation$PostDelete$postDelete({
    required this.id,
    required this.ok,
    this.$__typename = 'DeletePostResponse',
  });

  factory Mutation$PostDelete$postDelete.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$ok = json['ok'];
    final l$$__typename = json['__typename'];
    return Mutation$PostDelete$postDelete(
      id: (l$id as String),
      ok: (l$ok as bool),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final bool ok;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$ok = ok;
    _resultData['ok'] = l$ok;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$ok = ok;
    final l$$__typename = $__typename;
    return Object.hashAll([l$id, l$ok, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$PostDelete$postDelete ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$ok = ok;
    final lOther$ok = other.ok;
    if (l$ok != lOther$ok) {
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

extension UtilityExtension$Mutation$PostDelete$postDelete
    on Mutation$PostDelete$postDelete {
  CopyWith$Mutation$PostDelete$postDelete<Mutation$PostDelete$postDelete>
  get copyWith => CopyWith$Mutation$PostDelete$postDelete(this, (i) => i);
}

abstract class CopyWith$Mutation$PostDelete$postDelete<TRes> {
  factory CopyWith$Mutation$PostDelete$postDelete(
    Mutation$PostDelete$postDelete instance,
    TRes Function(Mutation$PostDelete$postDelete) then,
  ) = _CopyWithImpl$Mutation$PostDelete$postDelete;

  factory CopyWith$Mutation$PostDelete$postDelete.stub(TRes res) =
      _CopyWithStubImpl$Mutation$PostDelete$postDelete;

  TRes call({String? id, bool? ok, String? $__typename});
}

class _CopyWithImpl$Mutation$PostDelete$postDelete<TRes>
    implements CopyWith$Mutation$PostDelete$postDelete<TRes> {
  _CopyWithImpl$Mutation$PostDelete$postDelete(this._instance, this._then);

  final Mutation$PostDelete$postDelete _instance;

  final TRes Function(Mutation$PostDelete$postDelete) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? ok = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$PostDelete$postDelete(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      ok: ok == _undefined || ok == null ? _instance.ok : (ok as bool),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$PostDelete$postDelete<TRes>
    implements CopyWith$Mutation$PostDelete$postDelete<TRes> {
  _CopyWithStubImpl$Mutation$PostDelete$postDelete(this._res);

  TRes _res;

  call({String? id, bool? ok, String? $__typename}) => _res;
}
