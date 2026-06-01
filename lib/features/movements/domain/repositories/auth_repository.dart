abstract class AuthRepository {
  Future<String> login(String username, String password);
  Future<String?> getToken();
  Future<void> logout();
}
