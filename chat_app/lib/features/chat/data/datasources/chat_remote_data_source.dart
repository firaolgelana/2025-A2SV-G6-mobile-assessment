import 'dart:convert';

import 'package:chat_app/core/utils/api_client_helper.dart';
import 'package:chat_app/features/auth/data/models/user_model.dart';
import 'package:chat_app/features/auth/domain/entities/user.dart';
import 'package:chat_app/features/chat/data/models/chat_models.dart';
import 'package:chat_app/features/chat/data/models/message_models.dart';
import 'package:chat_app/features/chat/domain/entities/chat.dart';
import 'package:chat_app/features/chat/domain/entities/message.dart';
import 'package:dartz/dartz.dart';

abstract class ChatRemoteDataSource {
  Future<Unit> deleteChat(String chatId, String token);
  Future<List<Message>> getChatMessages(String chatId, String token);
  Future<Chat> initiateChat(Chat chat, String token);
  Future<Chat> getMyChatById(String chatId, String token);
  Future<List<Chat>> getAllChats(String token);
  Future<List<User>> getUsers(String token);
}

class ChatRemoteDataSourceImp implements ChatRemoteDataSource {
  final baseUrl =
      "https://g5-flutter-learning-path-be-tvum.onrender.com/api/v3";
  final ApiClientHelper apiClientHelper;
  ChatRemoteDataSourceImp(this.apiClientHelper);
  String errorHandler(code) {
    if (code == 400) return 'Bad Request';
    if (code == 401) return 'Unauthorized';
    if (code >= 500) return 'Server Error';
    return 'Failed to register user';
  }

  @override
  Future<Unit> deleteChat(String chatId, String token) async {
    final response = await apiClientHelper.delete(
      '$baseUrl/chats/$chatId',
      token: token,
    );
    if (response.statusCode == 200) {
      // await L
      return unit;
    } else {
      final message = errorHandler(response.statusCode);
      throw Exception(message);
    }
  }

  @override
  Future<List<Chat>> getAllChats(String token) async {
    final response = await apiClientHelper.get('$baseUrl/chats', token: token);
    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      final List<dynamic> jsonList = decoded['data'];
      return jsonList.map((json) => ChatModels.fromJson(json)).toList();
    } else {
      final message = errorHandler(response.statusCode);
      throw Exception(message);
    }
  }

  @override
  Future<List<Message>> getChatMessages(String chatId, String token) async {
    final response = await apiClientHelper.get(
      '$baseUrl/chats/$chatId',
      token: token,
    );
    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      final List<dynamic> jsonList = decoded['data'];
      return jsonList.map((json) => MessageModels.fromJson(json)).toList();
    } else {
      final message = errorHandler(response.statusCode);
      throw Exception(message);
    }
  }

  @override
  Future<Chat> getMyChatById(String chatId, String token) async {
    final response = await apiClientHelper.get(
      '$baseUrl/chats/$chatId',
      token: token,
    );
    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      final jsonString = decoded['data'];
      return jsonString;
    } else {
      final message = errorHandler(response.statusCode);
      throw Exception(message);
    }
  }

  @override
  Future<Chat> initiateChat(Chat chat, String token) async {
    final response = await apiClientHelper.get('$baseUrl/chats', token: token);
    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      final jsonString = decoded['data'];
      return jsonString;
    } else {
      final message = errorHandler(response.statusCode);
      throw Exception(message);
    }
  }

  @override
  Future<List<User>> getUsers(String token) async {
    final response = await apiClientHelper.get('$baseUrl/users', token: token);
    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      final List<dynamic> jsonList = decoded['data'];
      return jsonList.map<User>((json) => UserModel.fromJson(json)).toList();
    }
    else{
      final message = errorHandler(response.statusCode);
      throw Exception(message);
    }
  }
}
