import 'package:chat_app/core/error/failure.dart';
import 'package:chat_app/features/auth/domain/entities/user.dart';
import 'package:chat_app/features/chat/domain/repositories/chat_repository.dart';
import 'package:dartz/dartz.dart';

class GetUsers {
  final ChatRepository repository;
  GetUsers(this.repository);
  Future<Either<Failure, List<User>>> call(String token){
    return repository.getUsers(token);
  }
}
