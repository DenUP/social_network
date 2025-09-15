import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:share_your_tales/core/graphql/fragments/user_fragments.graphql.dart';
import 'package:share_your_tales/features/profile/domain/repository/profile_local_data_source.dart';

class ProfileLocalDataSourceImpl implements ProfileLocalDataSource {
  final FlutterSecureStorage secureStorage;

  static const _userKey = 'user';

  ProfileLocalDataSourceImpl({required this.secureStorage});
  @override
  Future<Fragment$UserModel?> getUser() async {
    final jsonUser = await secureStorage.read(key: _userKey);
    if (jsonUser == null) return null;
    return Fragment$UserModel.fromJson(jsonDecode(jsonUser));
  }

  @override
  Future<void> delUser() async {
    await secureStorage.delete(key: _userKey);
  }

  @override
  Future<void> saveUser(Fragment$UserModel user) async {
    final jsonUser = jsonEncode(user.toJson());
    await secureStorage.write(key: _userKey, value: jsonUser);
  }
}
