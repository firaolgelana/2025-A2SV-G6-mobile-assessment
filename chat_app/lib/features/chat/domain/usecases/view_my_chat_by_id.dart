import 'package:chat_app/core/error/failure.dart';
import 'package:chat_app/features/chat/domain/entities/chat.dart';
import 'package:chat_app/features/chat/domain/repositories/chat_repository.dart';
import 'package:dartz/dartz.dart';

class ViewMyChatById {
  final ChatRepository repository;
  ViewMyChatById(this.repository);

  Future<Either<Failure, Chat>> call(String chatId, String token) {
    return repository.getMyChatById(chatId, token);
  }
}
