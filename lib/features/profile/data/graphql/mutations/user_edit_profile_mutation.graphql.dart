import '../../../../../core/graphql/fragments/user_fragments.graphql.dart';
import '../../../../../core/graphql/schema.graphql.dart';
import 'package:gql/ast.dart';

class Variables$Mutation$UserEditProfile {
  factory Variables$Mutation$UserEditProfile({
    required Input$EditProfileRequest input,
  }) => Variables$Mutation$UserEditProfile._({r'input': input});

  Variables$Mutation$UserEditProfile._(this._$data);

  factory Variables$Mutation$UserEditProfile.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$EditProfileRequest.fromJson(
      (l$input as Map<String, dynamic>),
    );
    return Variables$Mutation$UserEditProfile._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$EditProfileRequest get input =>
      (_$data['input'] as Input$EditProfileRequest);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$UserEditProfile<
    Variables$Mutation$UserEditProfile
  >
  get copyWith => CopyWith$Variables$Mutation$UserEditProfile(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$UserEditProfile ||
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

abstract class CopyWith$Variables$Mutation$UserEditProfile<TRes> {
  factory CopyWith$Variables$Mutation$UserEditProfile(
    Variables$Mutation$UserEditProfile instance,
    TRes Function(Variables$Mutation$UserEditProfile) then,
  ) = _CopyWithImpl$Variables$Mutation$UserEditProfile;

  factory CopyWith$Variables$Mutation$UserEditProfile.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$UserEditProfile;

  TRes call({Input$EditProfileRequest? input});
}

class _CopyWithImpl$Variables$Mutation$UserEditProfile<TRes>
    implements CopyWith$Variables$Mutation$UserEditProfile<TRes> {
  _CopyWithImpl$Variables$Mutation$UserEditProfile(this._instance, this._then);

  final Variables$Mutation$UserEditProfile _instance;

  final TRes Function(Variables$Mutation$UserEditProfile) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Mutation$UserEditProfile._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$EditProfileRequest),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$UserEditProfile<TRes>
    implements CopyWith$Variables$Mutation$UserEditProfile<TRes> {
  _CopyWithStubImpl$Variables$Mutation$UserEditProfile(this._res);

  TRes _res;

  call({Input$EditProfileRequest? input}) => _res;
}

class Mutation$UserEditProfile {
  Mutation$UserEditProfile({
    required this.userEditProfile,
    this.$__typename = 'Mutation',
  });

  factory Mutation$UserEditProfile.fromJson(Map<String, dynamic> json) {
    final l$userEditProfile = json['userEditProfile'];
    final l$$__typename = json['__typename'];
    return Mutation$UserEditProfile(
      userEditProfile: Mutation$UserEditProfile$userEditProfile.fromJson(
        (l$userEditProfile as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$UserEditProfile$userEditProfile userEditProfile;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$userEditProfile = userEditProfile;
    _resultData['userEditProfile'] = l$userEditProfile.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$userEditProfile = userEditProfile;
    final l$$__typename = $__typename;
    return Object.hashAll([l$userEditProfile, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UserEditProfile ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$userEditProfile = userEditProfile;
    final lOther$userEditProfile = other.userEditProfile;
    if (l$userEditProfile != lOther$userEditProfile) {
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

extension UtilityExtension$Mutation$UserEditProfile
    on Mutation$UserEditProfile {
  CopyWith$Mutation$UserEditProfile<Mutation$UserEditProfile> get copyWith =>
      CopyWith$Mutation$UserEditProfile(this, (i) => i);
}

abstract class CopyWith$Mutation$UserEditProfile<TRes> {
  factory CopyWith$Mutation$UserEditProfile(
    Mutation$UserEditProfile instance,
    TRes Function(Mutation$UserEditProfile) then,
  ) = _CopyWithImpl$Mutation$UserEditProfile;

  factory CopyWith$Mutation$UserEditProfile.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UserEditProfile;

  TRes call({
    Mutation$UserEditProfile$userEditProfile? userEditProfile,
    String? $__typename,
  });
  CopyWith$Mutation$UserEditProfile$userEditProfile<TRes> get userEditProfile;
}

class _CopyWithImpl$Mutation$UserEditProfile<TRes>
    implements CopyWith$Mutation$UserEditProfile<TRes> {
  _CopyWithImpl$Mutation$UserEditProfile(this._instance, this._then);

  final Mutation$UserEditProfile _instance;

  final TRes Function(Mutation$UserEditProfile) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? userEditProfile = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UserEditProfile(
      userEditProfile: userEditProfile == _undefined || userEditProfile == null
          ? _instance.userEditProfile
          : (userEditProfile as Mutation$UserEditProfile$userEditProfile),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$UserEditProfile$userEditProfile<TRes> get userEditProfile {
    final local$userEditProfile = _instance.userEditProfile;
    return CopyWith$Mutation$UserEditProfile$userEditProfile(
      local$userEditProfile,
      (e) => call(userEditProfile: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$UserEditProfile<TRes>
    implements CopyWith$Mutation$UserEditProfile<TRes> {
  _CopyWithStubImpl$Mutation$UserEditProfile(this._res);

  TRes _res;

  call({
    Mutation$UserEditProfile$userEditProfile? userEditProfile,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$UserEditProfile$userEditProfile<TRes> get userEditProfile =>
      CopyWith$Mutation$UserEditProfile$userEditProfile.stub(_res);
}

const documentNodeMutationUserEditProfile = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'UserEditProfile'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'EditProfileRequest'),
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
            name: NameNode(value: 'userEditProfile'),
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
                      InlineFragmentNode(
                        typeCondition: TypeConditionNode(
                          on: NamedTypeNode(
                            name: NameNode(value: 'PhoneAlreadyUsedProblem'),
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

class Mutation$UserEditProfile$userEditProfile {
  Mutation$UserEditProfile$userEditProfile({
    this.user,
    this.problem,
    this.$__typename = 'EditProfileResponse',
  });

  factory Mutation$UserEditProfile$userEditProfile.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$user = json['user'];
    final l$problem = json['problem'];
    final l$$__typename = json['__typename'];
    return Mutation$UserEditProfile$userEditProfile(
      user: l$user == null
          ? null
          : Fragment$UserModel.fromJson((l$user as Map<String, dynamic>)),
      problem: l$problem == null
          ? null
          : Mutation$UserEditProfile$userEditProfile$problem.fromJson(
              (l$problem as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final Fragment$UserModel? user;

  final Mutation$UserEditProfile$userEditProfile$problem? problem;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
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
    final l$user = user;
    final l$problem = problem;
    final l$$__typename = $__typename;
    return Object.hashAll([l$user, l$problem, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UserEditProfile$userEditProfile ||
        runtimeType != other.runtimeType) {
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

extension UtilityExtension$Mutation$UserEditProfile$userEditProfile
    on Mutation$UserEditProfile$userEditProfile {
  CopyWith$Mutation$UserEditProfile$userEditProfile<
    Mutation$UserEditProfile$userEditProfile
  >
  get copyWith =>
      CopyWith$Mutation$UserEditProfile$userEditProfile(this, (i) => i);
}

abstract class CopyWith$Mutation$UserEditProfile$userEditProfile<TRes> {
  factory CopyWith$Mutation$UserEditProfile$userEditProfile(
    Mutation$UserEditProfile$userEditProfile instance,
    TRes Function(Mutation$UserEditProfile$userEditProfile) then,
  ) = _CopyWithImpl$Mutation$UserEditProfile$userEditProfile;

  factory CopyWith$Mutation$UserEditProfile$userEditProfile.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UserEditProfile$userEditProfile;

  TRes call({
    Fragment$UserModel? user,
    Mutation$UserEditProfile$userEditProfile$problem? problem,
    String? $__typename,
  });
  CopyWith$Fragment$UserModel<TRes> get user;
  CopyWith$Mutation$UserEditProfile$userEditProfile$problem<TRes> get problem;
}

class _CopyWithImpl$Mutation$UserEditProfile$userEditProfile<TRes>
    implements CopyWith$Mutation$UserEditProfile$userEditProfile<TRes> {
  _CopyWithImpl$Mutation$UserEditProfile$userEditProfile(
    this._instance,
    this._then,
  );

  final Mutation$UserEditProfile$userEditProfile _instance;

  final TRes Function(Mutation$UserEditProfile$userEditProfile) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? user = _undefined,
    Object? problem = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UserEditProfile$userEditProfile(
      user: user == _undefined ? _instance.user : (user as Fragment$UserModel?),
      problem: problem == _undefined
          ? _instance.problem
          : (problem as Mutation$UserEditProfile$userEditProfile$problem?),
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

  CopyWith$Mutation$UserEditProfile$userEditProfile$problem<TRes> get problem {
    final local$problem = _instance.problem;
    return local$problem == null
        ? CopyWith$Mutation$UserEditProfile$userEditProfile$problem.stub(
            _then(_instance),
          )
        : CopyWith$Mutation$UserEditProfile$userEditProfile$problem(
            local$problem,
            (e) => call(problem: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$UserEditProfile$userEditProfile<TRes>
    implements CopyWith$Mutation$UserEditProfile$userEditProfile<TRes> {
  _CopyWithStubImpl$Mutation$UserEditProfile$userEditProfile(this._res);

  TRes _res;

  call({
    Fragment$UserModel? user,
    Mutation$UserEditProfile$userEditProfile$problem? problem,
    String? $__typename,
  }) => _res;

  CopyWith$Fragment$UserModel<TRes> get user =>
      CopyWith$Fragment$UserModel.stub(_res);

  CopyWith$Mutation$UserEditProfile$userEditProfile$problem<TRes> get problem =>
      CopyWith$Mutation$UserEditProfile$userEditProfile$problem.stub(_res);
}

class Mutation$UserEditProfile$userEditProfile$problem {
  Mutation$UserEditProfile$userEditProfile$problem({required this.$__typename});

  factory Mutation$UserEditProfile$userEditProfile$problem.fromJson(
    Map<String, dynamic> json,
  ) {
    switch (json["__typename"] as String) {
      case "EmailAlreadyUsedProblem":
        return Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem.fromJson(
          json,
        );

      case "PhoneAlreadyUsedProblem":
        return Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem.fromJson(
          json,
        );

      default:
        final l$$__typename = json['__typename'];
        return Mutation$UserEditProfile$userEditProfile$problem(
          $__typename: (l$$__typename as String),
        );
    }
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UserEditProfile$userEditProfile$problem ||
        runtimeType != other.runtimeType) {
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

extension UtilityExtension$Mutation$UserEditProfile$userEditProfile$problem
    on Mutation$UserEditProfile$userEditProfile$problem {
  CopyWith$Mutation$UserEditProfile$userEditProfile$problem<
    Mutation$UserEditProfile$userEditProfile$problem
  >
  get copyWith =>
      CopyWith$Mutation$UserEditProfile$userEditProfile$problem(this, (i) => i);

  _T when<_T>({
    required _T Function(
      Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem,
    )
    emailAlreadyUsedProblem,
    required _T Function(
      Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem,
    )
    phoneAlreadyUsedProblem,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "EmailAlreadyUsedProblem":
        return emailAlreadyUsedProblem(
          this
              as Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem,
        );

      case "PhoneAlreadyUsedProblem":
        return phoneAlreadyUsedProblem(
          this
              as Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem,
        );

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(
      Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem,
    )?
    emailAlreadyUsedProblem,
    _T Function(
      Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem,
    )?
    phoneAlreadyUsedProblem,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "EmailAlreadyUsedProblem":
        if (emailAlreadyUsedProblem != null) {
          return emailAlreadyUsedProblem(
            this
                as Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem,
          );
        } else {
          return orElse();
        }

      case "PhoneAlreadyUsedProblem":
        if (phoneAlreadyUsedProblem != null) {
          return phoneAlreadyUsedProblem(
            this
                as Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem,
          );
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

abstract class CopyWith$Mutation$UserEditProfile$userEditProfile$problem<TRes> {
  factory CopyWith$Mutation$UserEditProfile$userEditProfile$problem(
    Mutation$UserEditProfile$userEditProfile$problem instance,
    TRes Function(Mutation$UserEditProfile$userEditProfile$problem) then,
  ) = _CopyWithImpl$Mutation$UserEditProfile$userEditProfile$problem;

  factory CopyWith$Mutation$UserEditProfile$userEditProfile$problem.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$UserEditProfile$userEditProfile$problem;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Mutation$UserEditProfile$userEditProfile$problem<TRes>
    implements CopyWith$Mutation$UserEditProfile$userEditProfile$problem<TRes> {
  _CopyWithImpl$Mutation$UserEditProfile$userEditProfile$problem(
    this._instance,
    this._then,
  );

  final Mutation$UserEditProfile$userEditProfile$problem _instance;

  final TRes Function(Mutation$UserEditProfile$userEditProfile$problem) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) => _then(
    Mutation$UserEditProfile$userEditProfile$problem(
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$UserEditProfile$userEditProfile$problem<TRes>
    implements CopyWith$Mutation$UserEditProfile$userEditProfile$problem<TRes> {
  _CopyWithStubImpl$Mutation$UserEditProfile$userEditProfile$problem(this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}

class Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem
    implements Mutation$UserEditProfile$userEditProfile$problem {
  Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem({
    required this.message,
    this.$__typename = 'EmailAlreadyUsedProblem',
  });

  factory Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem(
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
    if (other
            is! Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem ||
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

extension UtilityExtension$Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem
    on Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem {
  CopyWith$Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem<
    Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem
  >
  get copyWith =>
      CopyWith$Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem<
  TRes
> {
  factory CopyWith$Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem(
    Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem
    instance,
    TRes Function(
      Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem,
    )
    then,
  ) = _CopyWithImpl$Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem;

  factory CopyWith$Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem;

  TRes call({String? message, String? $__typename});
}

class _CopyWithImpl$Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem<
  TRes
>
    implements
        CopyWith$Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem<
          TRes
        > {
  _CopyWithImpl$Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem(
    this._instance,
    this._then,
  );

  final Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem
  _instance;

  final TRes Function(
    Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? message = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem(
      message: message == _undefined || message == null
          ? _instance.message
          : (message as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem<
  TRes
>
    implements
        CopyWith$Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem<
          TRes
        > {
  _CopyWithStubImpl$Mutation$UserEditProfile$userEditProfile$problem$$EmailAlreadyUsedProblem(
    this._res,
  );

  TRes _res;

  call({String? message, String? $__typename}) => _res;
}

class Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem
    implements Mutation$UserEditProfile$userEditProfile$problem {
  Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem({
    required this.message,
    this.$__typename = 'PhoneAlreadyUsedProblem',
  });

  factory Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem(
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
    if (other
            is! Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem ||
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

extension UtilityExtension$Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem
    on Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem {
  CopyWith$Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem<
    Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem
  >
  get copyWith =>
      CopyWith$Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem<
  TRes
> {
  factory CopyWith$Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem(
    Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem
    instance,
    TRes Function(
      Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem,
    )
    then,
  ) = _CopyWithImpl$Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem;

  factory CopyWith$Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem;

  TRes call({String? message, String? $__typename});
}

class _CopyWithImpl$Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem<
  TRes
>
    implements
        CopyWith$Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem<
          TRes
        > {
  _CopyWithImpl$Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem(
    this._instance,
    this._then,
  );

  final Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem
  _instance;

  final TRes Function(
    Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? message = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem(
      message: message == _undefined || message == null
          ? _instance.message
          : (message as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem<
  TRes
>
    implements
        CopyWith$Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem<
          TRes
        > {
  _CopyWithStubImpl$Mutation$UserEditProfile$userEditProfile$problem$$PhoneAlreadyUsedProblem(
    this._res,
  );

  TRes _res;

  call({String? message, String? $__typename}) => _res;
}
