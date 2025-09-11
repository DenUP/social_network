import 'package:share_your_tales/features/auth/domain/entity/user.dart';

abstract class ProfileRepository {
  Future<User?> getUser();
  Future<void> saveUser(User user);
}
