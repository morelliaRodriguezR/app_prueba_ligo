import 'dart:convert';

import '../models/movement_model.dart';

abstract class MovementsLocalDataSource {
  Future<List<MovementModel>> getCachedMovements();
}

class MovementsLocalDataSourceImpl implements MovementsLocalDataSource {
  // Simulated local data source (could be secure storage / sqlite)
  @override
  Future<List<MovementModel>> getCachedMovements() async {
    await Future.delayed(const Duration(milliseconds: 300));
    final data = _sampleJson;
    final list = (json.decode(data) as List)
        .map((e) => MovementModel.fromJson(e))
        .toList();
    return list;
  }
}

const String _sampleJson = '''
[
  {"id":"1","date":"2026-05-20T10:00:00Z","description":"Sueldo","amount":2500.0,"isIncome":true},
  {"id":"2","date":"2026-05-22T14:30:00Z","description":"Cafetería","amount":-4.5,"isIncome":false},
  {"id":"3","date":"2026-05-23T09:00:00Z","description":"Transferencia recibida","amount":120.0,"isIncome":true},
  {"id":"4","date":"2026-05-25T18:15:00Z","description":"Supermercado","amount":-76.35,"isIncome":false}
]
''';
