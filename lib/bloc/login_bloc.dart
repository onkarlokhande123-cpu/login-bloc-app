import 'package:flutter_bloc/flutter_bloc.dart';

import 'login_event.dart';
import 'login_state.dart';

/// Owns all login logic: validates the input, simulates a network call,
/// and emits the resulting [LoginState] — the UI never decides
/// success/failure itself, it only reacts to what this bloc emits.
class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitial()) {
    on<LoginSubmitted>(_onSubmitted);
  }

  Future<void> _onSubmitted(
    LoginSubmitted event,
    Emitter<LoginState> emit,
  ) async {
    final email = event.email.trim();
    final password = event.password;

    // Base requirement: both fields must be filled.
    if (email.isEmpty || password.isEmpty) {
      emit(const LoginError('Email and password cannot be empty'));
      return;
    }

    // Bonus validation.
    if (!email.contains('@')) {
      emit(const LoginError('Enter a valid email address'));
      return;
    }
    if (password.length < 6) {
      emit(const LoginError('Password must be at least 6 characters'));
      return;
    }

    emit(LoginLoading());

    // Simulated network/auth call — swap this for a real API call later.
    await Future.delayed(const Duration(seconds: 2));

    emit(LoginSuccess());
  }
}
