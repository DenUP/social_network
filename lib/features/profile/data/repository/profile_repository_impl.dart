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
    // TODO: implement editProfile
    throw UnimplementedError();
  }
}
