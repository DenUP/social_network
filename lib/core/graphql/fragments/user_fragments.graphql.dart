import 'package:gql/ast.dart';

class Fragment$UserModel {
  Fragment$UserModel({
    required this.id,
    this.firstName,
    this.lastName,
    this.middleName,
    required this.email,
    this.phone,
    this.avatarUrl,
    this.birthDate,
    this.gender,
    this.country,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    this.$__typename = 'UserModel',
  });

  factory Fragment$UserModel.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$middleName = json['middleName'];
    final l$email = json['email'];
    final l$phone = json['phone'];
    final l$avatarUrl = json['avatarUrl'];
    final l$birthDate = json['birthDate'];
    final l$gender = json['gender'];
    final l$country = json['country'];
    final l$createdAt = json['createdAt'];
    final l$updatedAt = json['updatedAt'];
    final l$deletedAt = json['deletedAt'];
    final l$$__typename = json['__typename'];
    return Fragment$UserModel(
      id: (l$id as String),
      firstName: (l$firstName as String?),
      lastName: (l$lastName as String?),
      middleName: (l$middleName as String?),
      email: (l$email as String),
      phone: (l$phone as String?),
      avatarUrl: (l$avatarUrl as String?),
      birthDate: (l$birthDate as String?),
      gender: (l$gender as String?),
      country: (l$country as String?),
      createdAt: (l$createdAt as String),
      updatedAt: (l$updatedAt as String),
      deletedAt: (l$deletedAt as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String? firstName;

  final String? lastName;

  final String? middleName;

  final String email;

  final String? phone;

  final String? avatarUrl;

  final String? birthDate;

  final String? gender;

  final String? country;

  final String createdAt;

  final String updatedAt;

  final String? deletedAt;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$firstName = firstName;
    _resultData['firstName'] = l$firstName;
    final l$lastName = lastName;
    _resultData['lastName'] = l$lastName;
    final l$middleName = middleName;
    _resultData['middleName'] = l$middleName;
    final l$email = email;
    _resultData['email'] = l$email;
    final l$phone = phone;
    _resultData['phone'] = l$phone;
    final l$avatarUrl = avatarUrl;
    _resultData['avatarUrl'] = l$avatarUrl;
    final l$birthDate = birthDate;
    _resultData['birthDate'] = l$birthDate;
    final l$gender = gender;
    _resultData['gender'] = l$gender;
    final l$country = country;
    _resultData['country'] = l$country;
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$deletedAt = deletedAt;
    _resultData['deletedAt'] = l$deletedAt;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$firstName = firstName;
    final l$lastName = lastName;
    final l$middleName = middleName;
    final l$email = email;
    final l$phone = phone;
    final l$avatarUrl = avatarUrl;
    final l$birthDate = birthDate;
    final l$gender = gender;
    final l$country = country;
    final l$createdAt = createdAt;
    final l$updatedAt = updatedAt;
    final l$deletedAt = deletedAt;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$firstName,
      l$lastName,
      l$middleName,
      l$email,
      l$phone,
      l$avatarUrl,
      l$birthDate,
      l$gender,
      l$country,
      l$createdAt,
      l$updatedAt,
      l$deletedAt,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$UserModel || runtimeType != other.runtimeType) {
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
    final l$lastName = lastName;
    final lOther$lastName = other.lastName;
    if (l$lastName != lOther$lastName) {
      return false;
    }
    final l$middleName = middleName;
    final lOther$middleName = other.middleName;
    if (l$middleName != lOther$middleName) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$phone = phone;
    final lOther$phone = other.phone;
    if (l$phone != lOther$phone) {
      return false;
    }
    final l$avatarUrl = avatarUrl;
    final lOther$avatarUrl = other.avatarUrl;
    if (l$avatarUrl != lOther$avatarUrl) {
      return false;
    }
    final l$birthDate = birthDate;
    final lOther$birthDate = other.birthDate;
    if (l$birthDate != lOther$birthDate) {
      return false;
    }
    final l$gender = gender;
    final lOther$gender = other.gender;
    if (l$gender != lOther$gender) {
      return false;
    }
    final l$country = country;
    final lOther$country = other.country;
    if (l$country != lOther$country) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$updatedAt = updatedAt;
    final lOther$updatedAt = other.updatedAt;
    if (l$updatedAt != lOther$updatedAt) {
      return false;
    }
    final l$deletedAt = deletedAt;
    final lOther$deletedAt = other.deletedAt;
    if (l$deletedAt != lOther$deletedAt) {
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

extension UtilityExtension$Fragment$UserModel on Fragment$UserModel {
  CopyWith$Fragment$UserModel<Fragment$UserModel> get copyWith =>
      CopyWith$Fragment$UserModel(this, (i) => i);
}

abstract class CopyWith$Fragment$UserModel<TRes> {
  factory CopyWith$Fragment$UserModel(
    Fragment$UserModel instance,
    TRes Function(Fragment$UserModel) then,
  ) = _CopyWithImpl$Fragment$UserModel;

  factory CopyWith$Fragment$UserModel.stub(TRes res) =
      _CopyWithStubImpl$Fragment$UserModel;

  TRes call({
    String? id,
    String? firstName,
    String? lastName,
    String? middleName,
    String? email,
    String? phone,
    String? avatarUrl,
    String? birthDate,
    String? gender,
    String? country,
    String? createdAt,
    String? updatedAt,
    String? deletedAt,
    String? $__typename,
  });
}

class _CopyWithImpl$Fragment$UserModel<TRes>
    implements CopyWith$Fragment$UserModel<TRes> {
  _CopyWithImpl$Fragment$UserModel(this._instance, this._then);

  final Fragment$UserModel _instance;

  final TRes Function(Fragment$UserModel) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? middleName = _undefined,
    Object? email = _undefined,
    Object? phone = _undefined,
    Object? avatarUrl = _undefined,
    Object? birthDate = _undefined,
    Object? gender = _undefined,
    Object? country = _undefined,
    Object? createdAt = _undefined,
    Object? updatedAt = _undefined,
    Object? deletedAt = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Fragment$UserModel(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      firstName: firstName == _undefined
          ? _instance.firstName
          : (firstName as String?),
      lastName: lastName == _undefined
          ? _instance.lastName
          : (lastName as String?),
      middleName: middleName == _undefined
          ? _instance.middleName
          : (middleName as String?),
      email: email == _undefined || email == null
          ? _instance.email
          : (email as String),
      phone: phone == _undefined ? _instance.phone : (phone as String?),
      avatarUrl: avatarUrl == _undefined
          ? _instance.avatarUrl
          : (avatarUrl as String?),
      birthDate: birthDate == _undefined
          ? _instance.birthDate
          : (birthDate as String?),
      gender: gender == _undefined ? _instance.gender : (gender as String?),
      country: country == _undefined ? _instance.country : (country as String?),
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as String),
      updatedAt: updatedAt == _undefined || updatedAt == null
          ? _instance.updatedAt
          : (updatedAt as String),
      deletedAt: deletedAt == _undefined
          ? _instance.deletedAt
          : (deletedAt as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Fragment$UserModel<TRes>
    implements CopyWith$Fragment$UserModel<TRes> {
  _CopyWithStubImpl$Fragment$UserModel(this._res);

  TRes _res;

  call({
    String? id,
    String? firstName,
    String? lastName,
    String? middleName,
    String? email,
    String? phone,
    String? avatarUrl,
    String? birthDate,
    String? gender,
    String? country,
    String? createdAt,
    String? updatedAt,
    String? deletedAt,
    String? $__typename,
  }) => _res;
}

const fragmentDefinitionUserModel = FragmentDefinitionNode(
  name: NameNode(value: 'UserModel'),
  typeCondition: TypeConditionNode(
    on: NamedTypeNode(name: NameNode(value: 'UserModel'), isNonNull: false),
  ),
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
        name: NameNode(value: 'lastName'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'middleName'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'email'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'phone'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'avatarUrl'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'birthDate'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'gender'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'country'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'createdAt'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'updatedAt'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'deletedAt'),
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
);
const documentNodeFragmentUserModel = DocumentNode(
  definitions: [fragmentDefinitionUserModel],
);
