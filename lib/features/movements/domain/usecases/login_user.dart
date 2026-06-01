import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class LoginUser implements UseCase<String, LoginParams> {
  final AuthRepository repository;

  LoginUser(this.repository);

  @override
  Future<String> call(LoginParams params) {
    return repository.login(params.username, params.password);
  }
}

class LoginParams {
  final String username;
  final String password;

  LoginParams({required this.username, required this.password});
}
