import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({required this.localDataSource});

  @override
  Future<String> login(String username, String password) async {
    final token = await localDataSource.login(username, password);
    await localDataSource.cacheToken(token);
    return token;
  }

  @override
  Future<String?> getToken() {
    return localDataSource.getToken();
  }

  @override
  Future<void> logout() {
    return localDataSource.clearToken();
  }
}
