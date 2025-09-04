import 'package:share_your_tales/features/auth/data/mapper/user_mapper.dart';
import 'package:share_your_tales/features/auth/domain/entity/user.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_local_data_source.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_remote_data_source.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });
  @override
  Future<User> signIn(String email, String password) async {
    try {
      final res = await remoteDataSource.signIn(email, password);
      final token = res.token;
      if (token != null) {
        await localDataSource.clearToken();
        await localDataSource.saveToken(token);
      }
      final user = res.user;
      if (user != null) {
        final userEntity = UserMapper().toUser(user);
        return userEntity;
      } else {
        throw Exception('User == null');
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}
