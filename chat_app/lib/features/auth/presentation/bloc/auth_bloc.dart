import 'package:bloc/bloc.dart';
import 'package:chat_app/features/auth/domain/entities/user.dart';
import 'package:chat_app/features/auth/domain/usecases/login.dart';
import 'package:chat_app/features/auth/domain/usecases/logout.dart';
import 'package:chat_app/features/auth/domain/usecases/sign_up.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:meta/meta.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final storage = FlutterSecureStorage();
  final Login loginUseCase;
  final Logout logoutUseCase;
  final SignUp signUpUseCase;
  AuthBloc({
    required this.loginUseCase,
    required this.logoutUseCase,
    required this.signUpUseCase,
  }) : super(InitialState()) {
    on<UserLogOut>(_onUserLogOut);
    on<RegisterUser>(_onRegisterUser);
    on<LoginUser>(_onLoginUser);
  }

  void _onUserLogOut(UserLogOut event, Emitter<AuthState> emit) async {
    await storage.deleteAll();
    emit(UserLoggedOutState());
  }

  void _onRegisterUser(RegisterUser event, Emitter<AuthState> emit) async {
    emit(LoadingState());
    final user = User(
      name: event.name,
      email: event.email,
      password: event.password,
    );
    final result = await signUpUseCase(user);
    result.fold(
      (failure) => emit(ErrorState(message: failure.message)),
      (_) =>
          emit(UserLoggedInState(email: event.email, password: event.password)),
    );
  }

  void _onLoginUser(LoginUser event, Emitter<AuthState> emit) async {
    emit(LoadingState());
    final user = User(email: event.email, password: event.password);
    final result = await loginUseCase(user);
    result.fold(
      (failure) => emit(ErrorState(message: failure.message)),
      (user) =>
          emit(UserLoggedInState(email: user.email, password: user.password)),
    );
  }
}
