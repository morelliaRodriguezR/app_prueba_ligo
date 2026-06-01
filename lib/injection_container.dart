import 'package:get_it/get_it.dart';
import 'features/movements/data/datasources/auth_local_data_source.dart';
import 'features/movements/data/datasources/movements_local_data_source.dart';
import 'features/movements/data/repositories/auth_repository_impl.dart';
import 'features/movements/data/repositories/movement_repository_impl.dart';
import 'features/movements/domain/repositories/auth_repository.dart';
import 'features/movements/domain/repositories/movement_repository.dart';
import 'features/movements/domain/usecases/get_current_token.dart';
import 'features/movements/domain/usecases/get_movements.dart';
import 'features/movements/domain/usecases/login_user.dart';
import 'features/movements/domain/usecases/logout_user.dart';
import 'features/movements/presentation/bloc/login_bloc.dart';
import 'features/movements/presentation/bloc/movements_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // BLoC
  sl.registerFactory(() => MovementsBloc(getMovements: sl()));
  sl.registerFactory(() => LoginBloc(loginUser: sl()));

  // Use cases
  sl.registerLazySingleton(() => GetMovements(sl()));
  sl.registerLazySingleton(() => LoginUser(sl()));
  sl.registerLazySingleton(() => GetCurrentToken(sl()));
  sl.registerLazySingleton(() => LogoutUser(sl()));

  // Repository
  sl.registerLazySingleton<MovementRepository>(
    () => MovementRepositoryImpl(localDataSource: sl()),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(localDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<MovementsLocalDataSource>(
    () => MovementsLocalDataSourceImpl(),
  );
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(),
  );
}
