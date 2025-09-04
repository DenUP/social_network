abstract class AuthRemoteDataSource {
  Future<Map<String, dynamic>> signIn(String email, String password);
}
