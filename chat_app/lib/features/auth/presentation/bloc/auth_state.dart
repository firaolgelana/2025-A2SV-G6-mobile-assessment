part of 'auth_bloc.dart';

@immutable
sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class InitialState extends AuthState {}

class LoadingState extends AuthState {}

class UserLoggedInState extends AuthState {
  final String email;
  final String password;
  const UserLoggedInState({required this.email, required this.password});
  @override
  List<Object?> get props => [email];
}

class UserLoggedOutState extends AuthState {}

class ErrorState extends AuthState {
  final String message;
  const ErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

// auth_state.dart
class AuthenticatedState extends AuthState {
  final String token;
  const AuthenticatedState(this.token);

  @override
  List<Object> get props => [token];
}

