import '../../../../core/error/exceptions.dart';
import '../../domain/entities/movement.dart';
import '../../domain/repositories/movement_repository.dart';
import '../datasources/movements_local_data_source.dart';

class MovementRepositoryImpl implements MovementRepository {
  final MovementsLocalDataSource localDataSource;

  MovementRepositoryImpl({required this.localDataSource});

  @override
  Future<List<Movement>> getMovements() async {
    try {
      final models = await localDataSource.getCachedMovements();
      return models;
    } on Exception {
      throw ServerException();
    }
  }
}
