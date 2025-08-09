import 'package:chat_app/core/error/failure.dart';
import 'package:chat_app/features/auth/domain/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class Logout {
  final UserRepository repository;

  Logout(this.repository);

  Future<Either<Failure, void>> call() {
    return repository.logoutUser();
  }
}