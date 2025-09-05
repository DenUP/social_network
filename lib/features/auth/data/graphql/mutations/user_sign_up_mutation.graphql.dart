import '../../../../../core/graphql/fragments/user_fragments.graphql.dart';
import '../../../../../core/graphql/schema.graphql.dart';
import 'package:gql/ast.dart';

class Variables$Mutation$UserSignUp {
  factory Variables$Mutation$UserSignUp({required Input$SignUpRequest input}) =>
      Variables$Mutation$UserSignUp._({r'input': input});

  Variables$Mutation$UserSignUp._(this._$data);

  factory Variables$Mutation$UserSignUp.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$SignUpRequest.fromJson(
      (l$input as Map<String, dynamic>),
    );
    return Variables$Mutation$UserSignUp._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$SignUpRequest get input => (_$data['input'] as Input$SignUpRequest);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$UserSignUp<Variables$Mutation$UserSignUp>
  get copyWith => CopyWith$Variables$Mutation$UserSignUp(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$UserSignUp ||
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

abstract class CopyWith$Variables$Mutation$UserSignUp<TRes> {
  factory CopyWith$Variables$Mutation$UserSignUp(
    Variables$Mutation$UserSignUp instance,
    TRes Function(Variables$Mutation$UserSignUp) then,
  ) = _CopyWithImpl$Variables$Mutation$UserSignUp;

  factory CopyWith$Variables$Mutation$UserSignUp.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$UserSignUp;

  TRes call({Input$SignUpRequest? input});
}

class _CopyWithImpl$Variables$Mutation$UserSignUp<TRes>
    implements CopyWith$Variables$Mutation$UserSignUp<TRes> {
  _CopyWithImpl$Variables$Mutation$UserSignUp(this._instance, this._then);

  final Variables$Mutation$UserSignUp _instance;

  final TRes Function(Variables$Mutation$UserSignUp) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Mutation$UserSignUp._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$SignUpRequest),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$UserSignUp<TRes>
    implements CopyWith$Variables$Mutation$UserSignUp<TRes> {
  _CopyWithStubImpl$Variables$Mutation$UserSignUp(this._res);

  TRes _res;

  call({Input$SignUpRequest? input}) => _res;
}

class Mutation$UserSignUp {
  Mutation$UserSignUp({
    required this.userSignUp,
    this.$__typename = 'Mutation',
  });

  factory Mutation$UserSignUp.fromJson(Map<String, dynamic> json) {
    final l$userSignUp = json['userSignUp'];
    final l$$__typename = json['__typename'];
    return Mutation$UserSignUp(
      userSignUp: Mutation$UserSignUp$userSignUp.fromJson(
        (l$userSignUp as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$UserSignUp$userSignUp userSignUp;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$userSignUp = userSignUp;
    _resultData['userSignUp'] = l$userSignUp.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$userSignUp = userSignUp;
    final l$$__typename = $__typename;
    return Object.hashAll([l$userSignUp, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UserSignUp || runtimeType != other.runtimeType) {
      return false;
    }
    final l$userSignUp = userSignUp;
    final lOther$userSignUp = other.userSignUp;
    if (l$userSignUp != lOther$userSignUp) {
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

extension UtilityExtension$Mutation$UserSignUp on Mutation$UserSignUp {
  CopyWith$Mutation$UserSignUp<Mutation$UserSignUp> get copyWith =>
      CopyWith$Mutation$UserSignUp(this, (i) => i);
}

abstract class CopyWith$Mutation$UserSignUp<TRes> {
  factory CopyWith$Mutation$UserSignUp(
    Mutation$UserSignUp instance,
    TRes Function(Mutation$UserSignUp) then,
  ) = _CopyWithImpl$Mutation$UserSignUp;

  factory CopyWith$Mutation$UserSignUp.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UserSignUp;

  TRes call({Mutation$UserSignUp$userSignUp? userSignUp, String? $__typename});
  CopyWith$Mutation$UserSignUp$userSignUp<TRes> get userSignUp;
}

class _CopyWithImpl$Mutation$UserSignUp<TRes>
    implements CopyWith$Mutation$UserSignUp<TRes> {
  _CopyWithImpl$Mutation$UserSignUp(this._instance, this._then);

  final Mutation$UserSignUp _instance;

  final TRes Function(Mutation$UserSignUp) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? userSignUp = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UserSignUp(
      userSignUp: userSignUp == _undefined || userSignUp == null
          ? _instance.userSignUp
          : (userSignUp as Mutation$UserSignUp$userSignUp),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$UserSignUp$userSignUp<TRes> get userSignUp {
    final local$userSignUp = _instance.userSignUp;
    return CopyWith$Mutation$UserSignUp$userSignUp(
      local$userSignUp,
      (e) => call(userSignUp: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$UserSignUp<TRes>
    implements CopyWith$Mutation$UserSignUp<TRes> {
  _CopyWithStubImpl$Mutation$UserSignUp(this._res);

  TRes _res;

  call({Mutation$UserSignUp$userSignUp? userSignUp, String? $__typename}) =>
      _res;

  CopyWith$Mutation$UserSignUp$userSignUp<TRes> get userSignUp =>
      CopyWith$Mutation$UserSignUp$userSignUp.stub(_res);
}

const documentNodeMutationUserSignUp = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'UserSignUp'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'SignUpRequest'),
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
            name: NameNode(value: 'userSignUp'),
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
                  name: NameNode(value: 'token'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'user'),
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
                  name: NameNode(value: 'problem'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      InlineFragmentNode(
                        typeCondition: TypeConditionNode(
                          on: NamedTypeNode(
                            name: NameNode(value: 'EmailAlreadyUsedProblem'),
                            isNonNull: false,
                          ),
                        ),
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'message'),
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
    fragmentDefinitionUserModel,
  ],
);

class Mutation$UserSignUp$userSignUp {
  Mutation$UserSignUp$userSignUp({
    this.token,
    this.user,
    this.problem,
    this.$__typename = 'SignUpResponse',
  });

  factory Mutation$UserSignUp$userSignUp.fromJson(Map<String, dynamic> json) {
    final l$token = json['token'];
    final l$user = json['user'];
    final l$problem = json['problem'];
    final l$$__typename = json['__typename'];
    return Mutation$UserSignUp$userSignUp(
      token: (l$token as String?),
      user: l$user == null
          ? null
          : Fragment$UserModel.fromJson((l$user as Map<String, dynamic>)),
      problem: l$problem == null
          ? null
          : Mutation$UserSignUp$userSignUp$problem.fromJson(
              (l$problem as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final String? token;

  final Fragment$UserModel? user;

  final Mutation$UserSignUp$userSignUp$problem? problem;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$token = token;
    _resultData['token'] = l$token;
    final l$user = user;
    _resultData['user'] = l$user?.toJson();
    final l$problem = problem;
    _resultData['problem'] = l$problem?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$token = token;
    final l$user = user;
    final l$problem = problem;
    final l$$__typename = $__typename;
    return Object.hashAll([l$token, l$user, l$problem, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UserSignUp$userSignUp ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$token = token;
    final lOther$token = other.token;
    if (l$token != lOther$token) {
      return false;
    }
    final l$user = user;
    final lOther$user = other.user;
    if (l$user != lOther$user) {
      return false;
    }
    final l$problem = problem;
    final lOther$problem = other.problem;
    if (l$problem != lOther$problem) {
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

extension UtilityExtension$Mutation$UserSignUp$userSignUp
    on Mutation$UserSignUp$userSignUp {
  CopyWith$Mutation$UserSignUp$userSignUp<Mutation$UserSignUp$userSignUp>
  get copyWith => CopyWith$Mutation$UserSignUp$userSignUp(this, (i) => i);
}

abstract class CopyWith$Mutation$UserSignUp$userSignUp<TRes> {
  factory CopyWith$Mutation$UserSignUp$userSignUp(
    Mutation$UserSignUp$userSignUp instance,
    TRes Function(Mutation$UserSignUp$userSignUp) then,
  ) = _CopyWithImpl$Mutation$UserSignUp$userSignUp;

  factory CopyWith$Mutation$UserSignUp$userSignUp.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UserSignUp$userSignUp;

  TRes call({
    String? token,
    Fragment$UserModel? user,
    Mutation$UserSignUp$userSignUp$problem? problem,
    String? $__typename,
  });
  CopyWith$Fragment$UserModel<TRes> get user;
  CopyWith$Mutation$UserSignUp$userSignUp$problem<TRes> get problem;
}

class _CopyWithImpl$Mutation$UserSignUp$userSignUp<TRes>
    implements CopyWith$Mutation$UserSignUp$userSignUp<TRes> {
  _CopyWithImpl$Mutation$UserSignUp$userSignUp(this._instance, this._then);

  final Mutation$UserSignUp$userSignUp _instance;

  final TRes Function(Mutation$UserSignUp$userSignUp) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? token = _undefined,
    Object? user = _undefined,
    Object? problem = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UserSignUp$userSignUp(
      token: token == _undefined ? _instance.token : (token as String?),
      user: user == _undefined ? _instance.user : (user as Fragment$UserModel?),
      problem: problem == _undefined
          ? _instance.problem
          : (problem as Mutation$UserSignUp$userSignUp$problem?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Fragment$UserModel<TRes> get user {
    final local$user = _instance.user;
    return local$user == null
        ? CopyWith$Fragment$UserModel.stub(_then(_instance))
        : CopyWith$Fragment$UserModel(local$user, (e) => call(user: e));
  }

  CopyWith$Mutation$UserSignUp$userSignUp$problem<TRes> get problem {
    final local$problem = _instance.problem;
    return local$problem == null
        ? CopyWith$Mutation$UserSignUp$userSignUp$problem.stub(_then(_instance))
        : CopyWith$Mutation$UserSignUp$userSignUp$problem(
            local$problem,
            (e) => call(problem: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$UserSignUp$userSignUp<TRes>
    implements CopyWith$Mutation$UserSignUp$userSignUp<TRes> {
  _CopyWithStubImpl$Mutation$UserSignUp$userSignUp(this._res);

  TRes _res;

  call({
    String? token,
    Fragment$UserModel? user,
    Mutation$UserSignUp$userSignUp$problem? problem,
    String? $__typename,
  }) => _res;

  CopyWith$Fragment$UserModel<TRes> get user =>
      CopyWith$Fragment$UserModel.stub(_res);

  CopyWith$Mutation$UserSignUp$userSignUp$problem<TRes> get problem =>
      CopyWith$Mutation$UserSignUp$userSignUp$problem.stub(_res);
}

class Mutation$UserSignUp$userSignUp$problem {
  Mutation$UserSignUp$userSignUp$problem({
    required this.message,
    this.$__typename = 'EmailAlreadyUsedProblem',
  });

  factory Mutation$UserSignUp$userSignUp$problem.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Mutation$UserSignUp$userSignUp$problem(
      message: (l$message as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String message;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$message = message;
    _resultData['message'] = l$message;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$message = message;
    final l$$__typename = $__typename;
    return Object.hashAll([l$message, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UserSignUp$userSignUp$problem ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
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

extension UtilityExtension$Mutation$UserSignUp$userSignUp$problem
    on Mutation$UserSignUp$userSignUp$problem {
  CopyWith$Mutation$UserSignUp$userSignUp$problem<
    Mutation$UserSignUp$userSignUp$problem
  >
  get copyWith =>
      CopyWith$Mutation$UserSignUp$userSignUp$problem(this, (i) => i);
}

abstract class CopyWith$Mutation$UserSignUp$userSignUp$problem<TRes> {
  factory CopyWith$Mutation$UserSignUp$userSignUp$problem(
    Mutation$UserSignUp$userSignUp$problem instance,
    TRes Function(Mutation$UserSignUp$userSignUp$problem) then,
  ) = _CopyWithImpl$Mutation$UserSignUp$userSignUp$problem;

  factory CopyWith$Mutation$UserSignUp$userSignUp$problem.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UserSignUp$userSignUp$problem;

  TRes call({String? message, String? $__typename});
}

class _CopyWithImpl$Mutation$UserSignUp$userSignUp$problem<TRes>
    implements CopyWith$Mutation$UserSignUp$userSignUp$problem<TRes> {
  _CopyWithImpl$Mutation$UserSignUp$userSignUp$problem(
    this._instance,
    this._then,
  );

  final Mutation$UserSignUp$userSignUp$problem _instance;

  final TRes Function(Mutation$UserSignUp$userSignUp$problem) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? message = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$UserSignUp$userSignUp$problem(
          message: message == _undefined || message == null
              ? _instance.message
              : (message as String),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Mutation$UserSignUp$userSignUp$problem<TRes>
    implements CopyWith$Mutation$UserSignUp$userSignUp$problem<TRes> {
  _CopyWithStubImpl$Mutation$UserSignUp$userSignUp$problem(this._res);

  TRes _res;

  call({String? message, String? $__typename}) => _res;
}
