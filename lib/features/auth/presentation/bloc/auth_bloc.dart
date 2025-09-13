import 'package:bloc/bloc.dart';
import 'package:flutter_easy_track/features/auth/domain/usecases/login_use_case.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  AuthBloc(this.loginUseCase) : super(AuthInitial()) {
    on<Login>((event, emit) async {
      emit(AuthLoading());
      try {
        final userId = await loginUseCase.execute(event.email, event.password);
        emit(AuthSuccess(userId: userId));
      } catch (e) {
        emit(AuthError());
      }
    });
  }
}
