import 'package:chat_app/core/error/failure.dart';
import 'package:chat_app/features/chat/domain/entities/message.dart';
import 'package:chat_app/features/chat/domain/repositories/chat_repository.dart';
import 'package:dartz/dartz.dart';

class GetChatMessages {
  final ChatRepository repository;
  GetChatMessages(this.repository);

  Future<Either<Failure, List<Message>>> call(String id, String token) {
    return repository.getChatMessages(id, token);
  }
}
