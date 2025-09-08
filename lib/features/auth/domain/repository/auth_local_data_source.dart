import 'package:share_your_tales/core/graphql/fragments/user_fragments.graphql.dart';

abstract class AuthLocalDataSource {
  Future<String?> getToken();
  Future<void> saveToken(String token);
  Future<void> clearToken();
  Future<void> saveUser(Fragment$UserModel user);
  Future<Fragment$UserModel?> getUser();
  Future<void> clearUser();
}
