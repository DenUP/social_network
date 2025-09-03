import '../../../../../core/graphql/schema.graphql.dart';
import 'package:gql/ast.dart';

class Variables$Mutation$UserSignIn {
  factory Variables$Mutation$UserSignIn({required Input$SignInRequest input}) =>
      Variables$Mutation$UserSignIn._({r'input': input});

  Variables$Mutation$UserSignIn._(this._$data);

  factory Variables$Mutation$UserSignIn.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$SignInRequest.fromJson(
      (l$input as Map<String, dynamic>),
    );
    return Variables$Mutation$UserSignIn._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$SignInRequest get input => (_$data['input'] as Input$SignInRequest);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$UserSignIn<Variables$Mutation$UserSignIn>
  get copyWith => CopyWith$Variables$Mutation$UserSignIn(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$UserSignIn ||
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

abstract class CopyWith$Variables$Mutation$UserSignIn<TRes> {
  factory CopyWith$Variables$Mutation$UserSignIn(
    Variables$Mutation$UserSignIn instance,
    TRes Function(Variables$Mutation$UserSignIn) then,
  ) = _CopyWithImpl$Variables$Mutation$UserSignIn;

  factory CopyWith$Variables$Mutation$UserSignIn.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$UserSignIn;

  TRes call({Input$SignInRequest? input});
}

class _CopyWithImpl$Variables$Mutation$UserSignIn<TRes>
    implements CopyWith$Variables$Mutation$UserSignIn<TRes> {
  _CopyWithImpl$Variables$Mutation$UserSignIn(this._instance, this._then);

  final Variables$Mutation$UserSignIn _instance;

  final TRes Function(Variables$Mutation$UserSignIn) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Mutation$UserSignIn._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$SignInRequest),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$UserSignIn<TRes>
    implements CopyWith$Variables$Mutation$UserSignIn<TRes> {
  _CopyWithStubImpl$Variables$Mutation$UserSignIn(this._res);

  TRes _res;

  call({Input$SignInRequest? input}) => _res;
}

class Mutation$UserSignIn {
  Mutation$UserSignIn({
    required this.userSignIn,
    this.$__typename = 'Mutation',
  });

  factory Mutation$UserSignIn.fromJson(Map<String, dynamic> json) {
    final l$userSignIn = json['userSignIn'];
    final l$$__typename = json['__typename'];
    return Mutation$UserSignIn(
      userSignIn: Mutation$UserSignIn$userSignIn.fromJson(
        (l$userSignIn as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$UserSignIn$userSignIn userSignIn;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$userSignIn = userSignIn;
    _resultData['userSignIn'] = l$userSignIn.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$userSignIn = userSignIn;
    final l$$__typename = $__typename;
    return Object.hashAll([l$userSignIn, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UserSignIn || runtimeType != other.runtimeType) {
      return false;
    }
    final l$userSignIn = userSignIn;
    final lOther$userSignIn = other.userSignIn;
    if (l$userSignIn != lOther$userSignIn) {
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

extension UtilityExtension$Mutation$UserSignIn on Mutation$UserSignIn {
  CopyWith$Mutation$UserSignIn<Mutation$UserSignIn> get copyWith =>
      CopyWith$Mutation$UserSignIn(this, (i) => i);
}

abstract class CopyWith$Mutation$UserSignIn<TRes> {
  factory CopyWith$Mutation$UserSignIn(
    Mutation$UserSignIn instance,
    TRes Function(Mutation$UserSignIn) then,
  ) = _CopyWithImpl$Mutation$UserSignIn;

  factory CopyWith$Mutation$UserSignIn.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UserSignIn;

  TRes call({Mutation$UserSignIn$userSignIn? userSignIn, String? $__typename});
  CopyWith$Mutation$UserSignIn$userSignIn<TRes> get userSignIn;
}

class _CopyWithImpl$Mutation$UserSignIn<TRes>
    implements CopyWith$Mutation$UserSignIn<TRes> {
  _CopyWithImpl$Mutation$UserSignIn(this._instance, this._then);

  final Mutation$UserSignIn _instance;

  final TRes Function(Mutation$UserSignIn) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? userSignIn = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UserSignIn(
      userSignIn: userSignIn == _undefined || userSignIn == null
          ? _instance.userSignIn
          : (userSignIn as Mutation$UserSignIn$userSignIn),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$UserSignIn$userSignIn<TRes> get userSignIn {
    final local$userSignIn = _instance.userSignIn;
    return CopyWith$Mutation$UserSignIn$userSignIn(
      local$userSignIn,
      (e) => call(userSignIn: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$UserSignIn<TRes>
    implements CopyWith$Mutation$UserSignIn<TRes> {
  _CopyWithStubImpl$Mutation$UserSignIn(this._res);

  TRes _res;

  call({Mutation$UserSignIn$userSignIn? userSignIn, String? $__typename}) =>
      _res;

  CopyWith$Mutation$UserSignIn$userSignIn<TRes> get userSignIn =>
      CopyWith$Mutation$UserSignIn$userSignIn.stub(_res);
}

const documentNodeMutationUserSignIn = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'UserSignIn'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'SignInRequest'),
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
            name: NameNode(value: 'userSignIn'),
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
                      FieldNode(
                        name: NameNode(value: 'id'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'firstName'),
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
                  name: NameNode(value: 'problem'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      InlineFragmentNode(
                        typeCondition: TypeConditionNode(
                          on: NamedTypeNode(
                            name: NameNode(
                              value: 'EmailOrPasswordIncorrectProblem',
                            ),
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
  ],
);

class Mutation$UserSignIn$userSignIn {
  Mutation$UserSignIn$userSignIn({
    this.token,
    this.user,
    this.problem,
    this.$__typename = 'SignInResponse',
  });

  factory Mutation$UserSignIn$userSignIn.fromJson(Map<String, dynamic> json) {
    final l$token = json['token'];
    final l$user = json['user'];
    final l$problem = json['problem'];
    final l$$__typename = json['__typename'];
    return Mutation$UserSignIn$userSignIn(
      token: (l$token as String?),
      user: l$user == null
          ? null
          : Mutation$UserSignIn$userSignIn$user.fromJson(
              (l$user as Map<String, dynamic>),
            ),
      problem: l$problem == null
          ? null
          : Mutation$UserSignIn$userSignIn$problem.fromJson(
              (l$problem as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final String? token;

  final Mutation$UserSignIn$userSignIn$user? user;

  final Mutation$UserSignIn$userSignIn$problem? problem;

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
    if (other is! Mutation$UserSignIn$userSignIn ||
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

extension UtilityExtension$Mutation$UserSignIn$userSignIn
    on Mutation$UserSignIn$userSignIn {
  CopyWith$Mutation$UserSignIn$userSignIn<Mutation$UserSignIn$userSignIn>
  get copyWith => CopyWith$Mutation$UserSignIn$userSignIn(this, (i) => i);
}

abstract class CopyWith$Mutation$UserSignIn$userSignIn<TRes> {
  factory CopyWith$Mutation$UserSignIn$userSignIn(
    Mutation$UserSignIn$userSignIn instance,
    TRes Function(Mutation$UserSignIn$userSignIn) then,
  ) = _CopyWithImpl$Mutation$UserSignIn$userSignIn;

  factory CopyWith$Mutation$UserSignIn$userSignIn.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UserSignIn$userSignIn;

  TRes call({
    String? token,
    Mutation$UserSignIn$userSignIn$user? user,
    Mutation$UserSignIn$userSignIn$problem? problem,
    String? $__typename,
  });
  CopyWith$Mutation$UserSignIn$userSignIn$user<TRes> get user;
  CopyWith$Mutation$UserSignIn$userSignIn$problem<TRes> get problem;
}

class _CopyWithImpl$Mutation$UserSignIn$userSignIn<TRes>
    implements CopyWith$Mutation$UserSignIn$userSignIn<TRes> {
  _CopyWithImpl$Mutation$UserSignIn$userSignIn(this._instance, this._then);

  final Mutation$UserSignIn$userSignIn _instance;

  final TRes Function(Mutation$UserSignIn$userSignIn) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? token = _undefined,
    Object? user = _undefined,
    Object? problem = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UserSignIn$userSignIn(
      token: token == _undefined ? _instance.token : (token as String?),
      user: user == _undefined
          ? _instance.user
          : (user as Mutation$UserSignIn$userSignIn$user?),
      problem: problem == _undefined
          ? _instance.problem
          : (problem as Mutation$UserSignIn$userSignIn$problem?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$UserSignIn$userSignIn$user<TRes> get user {
    final local$user = _instance.user;
    return local$user == null
        ? CopyWith$Mutation$UserSignIn$userSignIn$user.stub(_then(_instance))
        : CopyWith$Mutation$UserSignIn$userSignIn$user(
            local$user,
            (e) => call(user: e),
          );
  }

  CopyWith$Mutation$UserSignIn$userSignIn$problem<TRes> get problem {
    final local$problem = _instance.problem;
    return local$problem == null
        ? CopyWith$Mutation$UserSignIn$userSignIn$problem.stub(_then(_instance))
        : CopyWith$Mutation$UserSignIn$userSignIn$problem(
            local$problem,
            (e) => call(problem: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$UserSignIn$userSignIn<TRes>
    implements CopyWith$Mutation$UserSignIn$userSignIn<TRes> {
  _CopyWithStubImpl$Mutation$UserSignIn$userSignIn(this._res);

  TRes _res;

  call({
    String? token,
    Mutation$UserSignIn$userSignIn$user? user,
    Mutation$UserSignIn$userSignIn$problem? problem,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$UserSignIn$userSignIn$user<TRes> get user =>
      CopyWith$Mutation$UserSignIn$userSignIn$user.stub(_res);

  CopyWith$Mutation$UserSignIn$userSignIn$problem<TRes> get problem =>
      CopyWith$Mutation$UserSignIn$userSignIn$problem.stub(_res);
}

class Mutation$UserSignIn$userSignIn$user {
  Mutation$UserSignIn$userSignIn$user({
    required this.id,
    this.firstName,
    this.$__typename = 'UserModel',
  });

  factory Mutation$UserSignIn$userSignIn$user.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$firstName = json['firstName'];
    final l$$__typename = json['__typename'];
    return Mutation$UserSignIn$userSignIn$user(
      id: (l$id as String),
      firstName: (l$firstName as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String? firstName;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$firstName = firstName;
    _resultData['firstName'] = l$firstName;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$firstName = firstName;
    final l$$__typename = $__typename;
    return Object.hashAll([l$id, l$firstName, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UserSignIn$userSignIn$user ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$firstName = firstName;
    final lOther$firstName = other.firstName;
    if (l$firstName != lOther$firstName) {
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

extension UtilityExtension$Mutation$UserSignIn$userSignIn$user
    on Mutation$UserSignIn$userSignIn$user {
  CopyWith$Mutation$UserSignIn$userSignIn$user<
    Mutation$UserSignIn$userSignIn$user
  >
  get copyWith => CopyWith$Mutation$UserSignIn$userSignIn$user(this, (i) => i);
}

abstract class CopyWith$Mutation$UserSignIn$userSignIn$user<TRes> {
  factory CopyWith$Mutation$UserSignIn$userSignIn$user(
    Mutation$UserSignIn$userSignIn$user instance,
    TRes Function(Mutation$UserSignIn$userSignIn$user) then,
  ) = _CopyWithImpl$Mutation$UserSignIn$userSignIn$user;

  factory CopyWith$Mutation$UserSignIn$userSignIn$user.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UserSignIn$userSignIn$user;

  TRes call({String? id, String? firstName, String? $__typename});
}

class _CopyWithImpl$Mutation$UserSignIn$userSignIn$user<TRes>
    implements CopyWith$Mutation$UserSignIn$userSignIn$user<TRes> {
  _CopyWithImpl$Mutation$UserSignIn$userSignIn$user(this._instance, this._then);

  final Mutation$UserSignIn$userSignIn$user _instance;

  final TRes Function(Mutation$UserSignIn$userSignIn$user) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? firstName = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UserSignIn$userSignIn$user(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      firstName: firstName == _undefined
          ? _instance.firstName
          : (firstName as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$UserSignIn$userSignIn$user<TRes>
    implements CopyWith$Mutation$UserSignIn$userSignIn$user<TRes> {
  _CopyWithStubImpl$Mutation$UserSignIn$userSignIn$user(this._res);

  TRes _res;

  call({String? id, String? firstName, String? $__typename}) => _res;
}

class Mutation$UserSignIn$userSignIn$problem {
  Mutation$UserSignIn$userSignIn$problem({
    required this.message,
    this.$__typename = 'EmailOrPasswordIncorrectProblem',
  });

  factory Mutation$UserSignIn$userSignIn$problem.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Mutation$UserSignIn$userSignIn$problem(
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
    if (other is! Mutation$UserSignIn$userSignIn$problem ||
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

extension UtilityExtension$Mutation$UserSignIn$userSignIn$problem
    on Mutation$UserSignIn$userSignIn$problem {
  CopyWith$Mutation$UserSignIn$userSignIn$problem<
    Mutation$UserSignIn$userSignIn$problem
  >
  get copyWith =>
      CopyWith$Mutation$UserSignIn$userSignIn$problem(this, (i) => i);
}

abstract class CopyWith$Mutation$UserSignIn$userSignIn$problem<TRes> {
  factory CopyWith$Mutation$UserSignIn$userSignIn$problem(
    Mutation$UserSignIn$userSignIn$problem instance,
    TRes Function(Mutation$UserSignIn$userSignIn$problem) then,
  ) = _CopyWithImpl$Mutation$UserSignIn$userSignIn$problem;

  factory CopyWith$Mutation$UserSignIn$userSignIn$problem.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UserSignIn$userSignIn$problem;

  TRes call({String? message, String? $__typename});
}

class _CopyWithImpl$Mutation$UserSignIn$userSignIn$problem<TRes>
    implements CopyWith$Mutation$UserSignIn$userSignIn$problem<TRes> {
  _CopyWithImpl$Mutation$UserSignIn$userSignIn$problem(
    this._instance,
    this._then,
  );

  final Mutation$UserSignIn$userSignIn$problem _instance;

  final TRes Function(Mutation$UserSignIn$userSignIn$problem) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? message = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$UserSignIn$userSignIn$problem(
          message: message == _undefined || message == null
              ? _instance.message
              : (message as String),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Mutation$UserSignIn$userSignIn$problem<TRes>
    implements CopyWith$Mutation$UserSignIn$userSignIn$problem<TRes> {
  _CopyWithStubImpl$Mutation$UserSignIn$userSignIn$problem(this._res);

  TRes _res;

  call({String? message, String? $__typename}) => _res;
}
