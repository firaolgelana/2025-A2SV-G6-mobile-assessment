
import 'package:chat_app/core/error/failure.dart';
import 'package:chat_app/features/auth/domain/entities/user.dart';
import 'package:dartz/dartz.dart';

abstract class UserRepository {
  Future<Either<Failure, User>> registerUser(User user);
  
  Future<Either<Failure, User>> loginUser(User user);
  
  Future<Either<Failure, User>> logoutUser();
 
}