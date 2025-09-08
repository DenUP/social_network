import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:share_your_tales/core/graphql/fragments/user_fragments.graphql.dart';
import 'package:share_your_tales/features/auth/domain/entity/user.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_local_data_source.dart';

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final FlutterSecureStorage secureStorage;

  AuthLocalDataSourceImpl({required this.secureStorage});
  static const _tokenKey = 'access_token';
  static const _userKey = 'user';

  @override
  Future<void> saveToken(String token) async {
    await secureStorage.write(key: _tokenKey, value: token);
  }

  @override
  Future<String?> getToken() async {
    return await secureStorage.read(key: _tokenKey);
  }

  @override
  Future<void> clearToken() async {
    await secureStorage.delete(key: _tokenKey);
  }

  @override
  Future<void> clearUser() async {
    await secureStorage.delete(key: _userKey);
  }

  @override
  Future<Fragment$UserModel?> getUser() async {
    final jsonUser = await secureStorage.read(key: _userKey);
    if (jsonUser == null) return null;
    return Fragment$UserModel.fromJson(jsonDecode(jsonUser));
  }

  @override
  Future<void> saveUser(Fragment$UserModel user) async {
    final jsonUser = jsonEncode(user.toJson());
    await secureStorage.write(key: _userKey, value: jsonUser);
  }
}
