import 'dart:io';

import 'package:share_your_tales/features/auth/domain/entity/user.dart';

abstract class ProfileRepository {
  Future<User?> getUser();
  Future<void> saveUser(User user);
  Future<User> editProfile({
    required String email,
    String? firstName,
    String? lastName,
    String? middleName,
    String? phone,
    String? avatarUrl,
    String? birthDate,
    String? country,
    String? gender,
  });
  Future<String> uploadAvatar(File file);
  Future<void> delImageUrl(String fileName);
}
