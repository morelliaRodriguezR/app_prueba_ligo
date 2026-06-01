import 'package:bloc/bloc.dart';
import 'movements_event.dart';
import 'movements_state.dart';
import '../../domain/entities/movement.dart';
import '../../domain/usecases/get_movements.dart';
import '../../../../core/usecases/usecase.dart';

class MovementsBloc extends Bloc<MovementsEvent, MovementsState> {
  final GetMovements getMovements;
  List<Movement> _allMovements = [];
  String _query = '';
  MovementFilter _filter = MovementFilter.all;

  MovementsBloc({required this.getMovements}) : super(MovementsInitial()) {
    on<LoadMovements>(_onLoadMovements);
    on<RefreshMovements>(_onRefreshMovements);
    on<SearchMovements>(_onSearchMovements);
    on<FilterMovements>(_onFilterMovements);
  }

  Future<void> _onLoadMovements(
    LoadMovements event,
    Emitter<MovementsState> emit,
  ) async {
    emit(MovementsLoading());
    try {
      _allMovements = await getMovements.call(NoParams());
      emit(
        MovementsLoaded(
          movements: _applyFilters(),
          query: _query,
          filter: _filter,
        ),
      );
    } catch (_) {
      emit(MovementsError('No se pudieron cargar los movimientos'));
    }
  }

  Future<void> _onRefreshMovements(
    RefreshMovements event,
    Emitter<MovementsState> emit,
  ) async {
    try {
      _allMovements = await getMovements.call(NoParams());
      emit(
        MovementsLoaded(
          movements: _applyFilters(),
          query: _query,
          filter: _filter,
        ),
      );
    } catch (_) {
      emit(MovementsError('Error al refrescar'));
    }
  }

  void _onSearchMovements(SearchMovements event, Emitter<MovementsState> emit) {
    _query = event.query;
    emit(
      MovementsLoaded(
        movements: _applyFilters(),
        query: _query,
        filter: _filter,
      ),
    );
  }

  void _onFilterMovements(FilterMovements event, Emitter<MovementsState> emit) {
    _filter = event.filter;
    emit(
      MovementsLoaded(
        movements: _applyFilters(),
        query: _query,
        filter: _filter,
      ),
    );
  }

  List<Movement> _applyFilters() {
    return _allMovements.where((movement) {
      final matchesQuery = movement.description.toLowerCase().contains(
        _query.toLowerCase(),
      );
      final matchesFilter = switch (_filter) {
        MovementFilter.income => movement.isIncome,
        MovementFilter.outcome => !movement.isIncome,
        MovementFilter.all => true,
      };
      return matchesQuery && matchesFilter;
    }).toList();
  }
}
