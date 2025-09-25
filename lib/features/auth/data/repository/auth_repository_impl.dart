import 'package:graphql/client.dart';
import 'package:share_your_tales/dependecy_injection.dart';
import 'package:share_your_tales/features/auth/data/mapper/user_mapper.dart';
import 'package:share_your_tales/features/auth/domain/entity/user.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_local_data_source.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_remote_data_source.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;
  final UserMapper userMapper;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.userMapper,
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
        final userEntity = userMapper.toUser(user);
        await localDataSource.saveUser(user);
        return userEntity;
      } else {
        throw Exception('User == null');
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  @override
  Future<User> signUp(
    String email,
    String password,
    String passwordConfirm,
  ) async {
    try {
      final res = await remoteDataSource.signUp(
        email,
        password,
        passwordConfirm,
      );
      final token = res.token;
      if (token != null) {
        await localDataSource.clearToken();
        await localDataSource.saveToken(token);
      }
      final user = res.user;
      if (user != null) {
        final userEntity = userMapper.toUser(user);
        await localDataSource.saveUser(user);
        return userEntity;
      } else {
        throw Exception('User == null');
      }
    } catch (e) {
      throw Exception(e);
    }
  }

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
  Future<String?> getToken() async => await localDataSource.getToken();

  @override
  Future<void> saveToken(String token) async =>
      await localDataSource.saveToken(token);

  @override
  Future<void> signOut() async {
    await localDataSource.clearUser();
    await localDataSource.clearToken();
    getIt<GraphQLClient>().cache.store.reset();
  }
}
