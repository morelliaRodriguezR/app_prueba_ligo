import '../../domain/entities/movement.dart';

class MovementModel extends Movement {
  const MovementModel({
    required String id,
    required DateTime date,
    required String description,
    required double amount,
    required bool isIncome,
  }) : super(
         id: id,
         date: date,
         description: description,
         amount: amount,
         isIncome: isIncome,
       );

  factory MovementModel.fromJson(Map<String, dynamic> json) {
    return MovementModel(
      id: json['id'] as String,
      date: DateTime.parse(json['date'] as String),
      description: json['description'] as String,
      amount: (json['amount'] as num).toDouble(),
      isIncome: json['isIncome'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'description': description,
      'amount': amount,
      'isIncome': isIncome,
    };
  }
}
