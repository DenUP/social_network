abstract class AuthRepository {
  Future<Map<String, dynamic>> signIn(String email, String password);
}
