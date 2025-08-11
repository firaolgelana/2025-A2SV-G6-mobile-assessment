import 'package:chat_app/core/error/failure.dart';
import 'package:chat_app/features/chat/domain/entities/chat.dart';
import 'package:chat_app/features/chat/domain/repositories/chat_repository.dart';
import 'package:dartz/dartz.dart';

class ViewMyChats {
  final ChatRepository repository;
  ViewMyChats(this.repository);

  Future<Either<Failure, List<Chat>>> call(String token) {
    return repository.getAllChats(token);
  }
}
