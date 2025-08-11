import 'package:chat_app/core/error/failure.dart';
import 'package:chat_app/core/network/network_info.dart';
import 'package:chat_app/features/auth/domain/entities/user.dart';
import 'package:chat_app/features/chat/data/datasources/chat_local_data_source.dart';
import 'package:chat_app/features/chat/data/datasources/chat_remote_data_source.dart';
import 'package:chat_app/features/chat/domain/entities/chat.dart';
import 'package:chat_app/features/chat/domain/entities/message.dart';
import 'package:chat_app/features/chat/domain/repositories/chat_repository.dart';
import 'package:dartz/dartz.dart';

class ChatRepositoryImp implements ChatRepository {
  final ChatLocalDataSource localDataSource;
  final ChatRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  ChatRepositoryImp({
    required this.localDataSource,
    required this.remoteDataSource,
    required this.networkInfo,
  });
  @override
  Future<Either<Failure, Unit>> deleteChat(String chatId, String token) async {
    final isConnected = await networkInfo.isConnected;
    if (isConnected) {
      try {
        await remoteDataSource.deleteChat(chatId, token);
        await localDataSource.deleteCachedChat(chatId);
        return Right(unit);
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      throw Exception('No Internet Connection');
    }
  }

  @override
  Future<Either<Failure, List<Chat>>> getAllChats(String token) async {
    final isConnected = await networkInfo.isConnected;
    if (isConnected) {
      try {
        final allChats = remoteDataSource.getAllChats(token);
        await localDataSource.cacheChats(await allChats);
        return Right(await allChats);
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      try {
        final localData = localDataSource.getCachedChats();
        return Right(await localData);
      } catch (e) {
        throw Exception('No internet connection');
      }
    }
  }

  @override
  Future<Either<Failure, List<Message>>> getChatMessages(
    String chatId,
    String token,
  ) async {
    final isConnected = await networkInfo.isConnected;
    if (isConnected) {
      try {
        final getChatMessage = remoteDataSource.getChatMessages(chatId, token);
        // await localDataSource.cacheChatMessages(await getChatMessage);
        return Right(await getChatMessage);
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      try {
        final getChatMessage = localDataSource.getCachedChatMessages(chatId);
        return Right(await getChatMessage);
      } catch (e) {
        throw Exception('No internet connection');
      }
    }
  }

  @override
  Future<Either<Failure, Chat>> getMyChatById(
    String chatId,
    String token,
  ) async {
    final isConnected = await networkInfo.isConnected;
    if (isConnected) {
      try {
        final getMyChatById = remoteDataSource.getMyChatById(chatId, token);
        return Right(await getMyChatById);
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      throw Exception('No internet connection');
    }
  }

  @override
  Future<Either<Failure, Chat>> initiateChat(Chat chat, String token) async {
    final isConnected = await networkInfo.isConnected;
    if (isConnected) {
      try {
        final initiateChat = await remoteDataSource.initiateChat(chat, token);
        return Right(initiateChat);
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      throw Exception('No internet connection');
    }
  }
  @override
  Future<Either<Failure, List<User>>>getUsers(String token)async{
    final isConnected = await networkInfo.isConnected;
    if(isConnected){
      final users = await remoteDataSource.getUsers(token);
      return Right(users);
    }
    else{
      throw Left(Exception('No internet connection'));
    }
  }
}
