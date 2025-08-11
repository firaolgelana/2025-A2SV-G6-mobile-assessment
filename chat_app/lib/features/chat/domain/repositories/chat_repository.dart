import 'package:chat_app/core/error/failure.dart';
import 'package:chat_app/features/auth/domain/entities/user.dart';
import 'package:chat_app/features/chat/domain/entities/chat.dart';
import 'package:chat_app/features/chat/domain/entities/message.dart';
import 'package:dartz/dartz.dart';

abstract class ChatRepository {
  Future<Either<Failure, Unit>> deleteChat(String chatId, String token);
  Future<Either<Failure, List<Message>>> getChatMessages(String chatId, String token);
  Future<Either<Failure, Chat>> initiateChat(Chat chat, String token);
  Future<Either<Failure, Chat>> getMyChatById(String chatId, String token);
  Future<Either<Failure, List<Chat>>> getAllChats(String token);
  Future<Either<Failure, List<User>>> getUsers(String token);

}
