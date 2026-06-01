import 'package:equatable/equatable.dart';
import '../../domain/entities/movement.dart';
import 'movements_event.dart';

abstract class MovementsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class MovementsInitial extends MovementsState {}

class MovementsLoading extends MovementsState {}

class MovementsLoaded extends MovementsState {
  final List<Movement> movements;
  final String query;
  final MovementFilter filter;

  MovementsLoaded({
    required this.movements,
    this.query = '',
    this.filter = MovementFilter.all,
  });

  @override
  List<Object?> get props => [movements, query, filter];
}

class MovementsError extends MovementsState {
  final String message;
  MovementsError(this.message);

  @override
  List<Object?> get props => [message];
}
