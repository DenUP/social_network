import 'package:share_your_tales/core/graphql/schema.graphql.dart';
import 'package:share_your_tales/features/auth/data/mapper/user_mapper.dart';
import 'package:share_your_tales/features/auth/domain/entity/user.dart';
import 'package:share_your_tales/features/profile/domain/repository/profile_local_data_source.dart';
import 'package:share_your_tales/features/profile/domain/repository/profile_remote_data_source.dart';
import 'package:share_your_tales/features/profile/domain/repository/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileLocalDataSource localDataSource;
  final ProfileRemoteDataSource remoteDataSource;
  final UserMapper userMapper;

  ProfileRepositoryImpl({
    required this.userMapper,
    required this.localDataSource,
    required this.remoteDataSource,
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
}
