import 'dart:io';
import 'package:path/path.dart' as path;

import 'package:share_your_tales/core/graphql/schema.graphql.dart';
import 'package:share_your_tales/core/utils/s3_image.dart';
import 'package:share_your_tales/features/auth/data/mapper/user_mapper.dart';
import 'package:share_your_tales/features/auth/domain/entity/user.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_local_data_source.dart';
import 'package:share_your_tales/features/profile/domain/repository/profile_local_data_source.dart';
import 'package:share_your_tales/features/profile/domain/repository/profile_remote_data_source.dart';
import 'package:share_your_tales/features/profile/domain/repository/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileLocalDataSource localDataSource;
  final ProfileRemoteDataSource remoteDataSource;
  final UserMapper userMapper;
  final AuthLocalDataSource authLocalDataSource;
  final S3Image s3image;

  ProfileRepositoryImpl({
    required this.userMapper,
    required this.localDataSource,
    required this.remoteDataSource,
    required this.authLocalDataSource,
    required this.s3image,
  });
  @override
  Future<User?> getUser() async {
    final userModel = await localDataSource.getUser();
    if (userModel == null) return null;
    return userMapper.toUser(userModel);
  }

  @override
  Future<void> saveUser(User user) async {
    final model = userMapper.toModel(user);
    await localDataSource.saveUser(model);
  }

  @override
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
  }) async {
    Enum$GenderType? genderResponse;
    if (gender == '1') {
      genderResponse = Enum$GenderType.MALE;
    } else if (gender == '2') {
      genderResponse = Enum$GenderType.FEMALE;
    } else {
      genderResponse = null;
    }
    final user = await remoteDataSource.userEditProfile(
      email: email,
      firstName: (firstName == null || firstName.isEmpty) ? null : firstName,
      lastName: (lastName == null || lastName.isEmpty) ? null : lastName,
      middleName: (middleName == null || middleName.isEmpty)
          ? null
          : middleName,
      phone: (phone == null || phone.isEmpty) ? null : phone,
      avatarUrl: (avatarUrl == null || avatarUrl.isEmpty) ? null : avatarUrl,
      birthDate: (birthDate == null || birthDate.isEmpty) ? null : birthDate,
      country: (country == null || country.isEmpty) ? null : country,
      gender: genderResponse,
    );
    final result = user.user;
    if (result != null) {
      await localDataSource.delUser();
      await localDataSource.saveUser(result);
      return userMapper.toUser(result);
    } else {
      throw Exception(user.problem);
    }
  }

  @override
  Future<String> uploadAvatar(File file) async {
    final token = await authLocalDataSource.getToken();
    if (token == null) {
      throw Exception('Token is nullable');
    }
    final fileName = path.basename(file.path);
    final getImageUrl = await s3image.getSignedUrl(
      token: token,
      fileName: fileName,
      fileCategory: 'AVATARS',
    );

    final uri = Uri.parse(getImageUrl);
    final fileUrl = uri.replace(query: '').toString();
    await s3image.uploadFileToS3(getImageUrl, file);
    return fileUrl;
  }

  @override
  Future<void> delImageUrl(String fileName) async {
    print("delImageUrl -  $fileName");
    final token = await authLocalDataSource.getToken();
    if (token == null) {
      throw Exception('Token is nullable');
    }
    final uri = Uri.parse(fileName);
    final fileKey = uri.path.substring(1);
    print('fileKey - $fileKey');
    await s3image.delImageUrl(
      token: token,
      fileName: fileKey,
      fileCategory: 'AVATARS',
    );
  }
}
