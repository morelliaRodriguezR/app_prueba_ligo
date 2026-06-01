import 'package:equatable/equatable.dart';

enum MovementFilter { all, income, outcome }

abstract class MovementsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadMovements extends MovementsEvent {}

class RefreshMovements extends MovementsEvent {}

class SearchMovements extends MovementsEvent {
  final String query;
  SearchMovements(this.query);

  @override
  List<Object?> get props => [query];
}

class FilterMovements extends MovementsEvent {
  final MovementFilter filter;

  FilterMovements(this.filter);

  @override
  List<Object?> get props => [filter];
}
