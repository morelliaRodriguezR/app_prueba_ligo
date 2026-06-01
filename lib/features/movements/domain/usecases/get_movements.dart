import '../../../../core/usecases/usecase.dart';
import '../entities/movement.dart';
import '../repositories/movement_repository.dart';

class GetMovements implements UseCase<List<Movement>, NoParams> {
  final MovementRepository repository;

  GetMovements(this.repository);

  @override
  Future<List<Movement>> call(NoParams params) {
    return repository.getMovements();
  }
}
