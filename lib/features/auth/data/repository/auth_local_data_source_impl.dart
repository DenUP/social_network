import 'package:share_your_tales/features/auth/domain/repository/auth_local_data_source.dart';

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  @override
  String? getToken() => '123';
}
