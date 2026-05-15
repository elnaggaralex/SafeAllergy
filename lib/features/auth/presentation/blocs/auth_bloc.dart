import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/login_with_email.dart';
import '../../domain/usecases/signup_with_email.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginWithEmail loginWithEmail;
  final SignupWithEmail signupWithEmail;

  AuthBloc({
    required this.loginWithEmail,
    required this.signupWithEmail,
  }) : super(AuthInitial()) {
    on<LoginRequestedEvent>((event, emit) async {
      emit(AuthLoading());
      final result = await loginWithEmail(LoginParams(email: event.email, password: event.password));
      result.fold(
        (failure) => emit(AuthError(failure.message)),
        (_) => emit(AuthAuthenticated()),
      );
    });

    on<SignupRequestedEvent>((event, emit) async {
      emit(AuthLoading());
      final result = await signupWithEmail(SignupParams(email: event.email, password: event.password, name: event.name));
      result.fold(
        (failure) => emit(AuthError(failure.message)),
        (_) => emit(AuthAuthenticated()),
      );
    });
  }
}
