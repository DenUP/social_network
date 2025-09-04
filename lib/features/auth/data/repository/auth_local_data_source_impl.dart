import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_local_data_source.dart';

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final FlutterSecureStorage secureStorage;

  AuthLocalDataSourceImpl({required this.secureStorage});
  @override
  Future<void> saveToken(String token) async {
    await secureStorage.write(key: 'access_token', value: token);
  }

  @override
  Future<String?> getToken() async {
    return await secureStorage.read(key: 'access_token');
  }

  @override
  Future<void> clearToken() async {
    await secureStorage.delete(key: 'access_token');
  }
}
