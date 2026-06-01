import 'package:bloc/bloc.dart';
import 'login_event.dart';
import 'login_state.dart';
import '../../domain/usecases/login_user.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUser loginUser;

  LoginBloc({required this.loginUser}) : super(LoginInitial()) {
    on<LoginRequested>((event, emit) async {
      emit(LoginLoading());
      try {
        await loginUser.call(
          LoginParams(username: event.username, password: event.password),
        );
        emit(LoginSuccess());
      } catch (e) {
        emit(LoginFailure('Usuario o contraseña incorrectos'));
      }
    });
  }
}
