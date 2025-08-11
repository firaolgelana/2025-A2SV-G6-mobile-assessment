import 'package:chat_app/core/error/failure.dart';
import 'package:chat_app/features/chat/domain/repositories/chat_repository.dart';
import 'package:dartz/dartz.dart';

class DeleteChat {
  final ChatRepository repository;
  DeleteChat(this.repository);
  Future<Either<Failure, Unit>> call(String id, String token) {
    return repository.deleteChat(id, token);
  }
}
