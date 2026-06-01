import 'package:equatable/equatable.dart';

class Movement extends Equatable {
  final String id;
  final DateTime date;
  final String description;
  final double amount;
  final bool isIncome;

  const Movement({
    required this.id,
    required this.date,
    required this.description,
    required this.amount,
    required this.isIncome,
  });

  @override
  List<Object?> get props => [id, date, description, amount, isIncome];
}
