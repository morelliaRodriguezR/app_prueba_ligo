import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:app_prueba_ligo/features/movements/domain/usecases/get_movements.dart';
import 'package:app_prueba_ligo/features/movements/domain/repositories/movement_repository.dart';
import 'package:app_prueba_ligo/features/movements/domain/entities/movement.dart';
import 'package:app_prueba_ligo/core/usecases/usecase.dart';

class _MockRepo extends Mock implements MovementRepository {}

void main() {
  late GetMovements usecase;
  late _MockRepo mockRepo;

  setUp(() {
    mockRepo = _MockRepo();
    usecase = GetMovements(mockRepo);
  });

  test('should get list of movements from repository', () async {
    final sample = [
      Movement(
        id: '1',
        date: DateTime.now(),
        description: 'X',
        amount: 10.0,
        isIncome: true,
      ),
    ];

    when(() => mockRepo.getMovements()).thenAnswer((_) async => sample);

    final result = await usecase.call(NoParams());

    expect(result, sample);
    verify(() => mockRepo.getMovements()).called(1);
  });
}
