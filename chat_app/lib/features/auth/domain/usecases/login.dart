import 'package:chat_app/core/error/failure.dart';
import 'package:chat_app/features/auth/domain/entities/user.dart';
import 'package:chat_app/features/auth/domain/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class Login {
  final UserRepository repository;
  Login(this.repository);
  Future<Either<Failure, User>> call(User user) {
    return repository.loginUser(user);
  }
  
}
