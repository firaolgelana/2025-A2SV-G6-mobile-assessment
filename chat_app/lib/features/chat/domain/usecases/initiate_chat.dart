import 'package:chat_app/core/error/failure.dart';
import 'package:chat_app/features/chat/domain/entities/chat.dart';
import 'package:chat_app/features/chat/domain/repositories/chat_repository.dart';
import 'package:dartz/dartz.dart';

class InitiateChat {
  final ChatRepository repository;
  InitiateChat(this.repository);

  Future<Either<Failure, Chat>> call(Chat chat, String token) {
    return repository.initiateChat(chat, token);
  }
}
