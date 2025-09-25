import 'package:share_your_tales/features/auth/domain/entity/user.dart';

abstract class AuthRepository {
  Future<User> signIn(String email, String password);
  Future<User> signUp(String email, String password, String passwordConfirm);
  Future<void> signOut();
  Future<User?> getUser();
  Future<void> saveUser(User user);
  Future<String?> getToken();
  Future<void> saveToken(String token);
}
