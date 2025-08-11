import 'package:chat_app/core/error/failure.dart';
import 'package:chat_app/features/chat/domain/entities/message.dart';
import 'package:dartz/dartz.dart';

abstract class MessageRepository {
  Future<Either<Failure, Message>> sendMessage(Message message, String token);
  Future<Either<Failure, List<Message>>> getMessages(
    String chatId,
    String token,
  );
  Stream<Message> listenForMessages(String chatId, String token);
}
