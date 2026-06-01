import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class GetCurrentToken implements UseCase<String?, NoParams> {
  final AuthRepository repository;

  GetCurrentToken(this.repository);

  @override
  Future<String?> call(NoParams params) {
    return repository.getToken();
  }
}
