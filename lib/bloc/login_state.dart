import 'package:equatable/equatable.dart';

/// Base class for every possible state of the login screen.
/// Modeled as separate classes (rather than one class with a status flag)
/// so each state only carries the data that's actually relevant to it —
/// only LoginError has a message, only LoginLoading means "show the spinner".
abstract class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object?> get props => [];
}

/// Nothing has happened yet — form is blank/untouched.
class LoginInitial extends LoginState {}

/// Validation passed; a "network call" is in progress.
class LoginLoading extends LoginState {}

/// Login succeeded.
class LoginSuccess extends LoginState {}

/// Validation or login failed, with a human-readable reason.
class LoginError extends LoginState {
  final String message;

  const LoginError(this.message);

  @override
  List<Object?> get props => [message];
}
