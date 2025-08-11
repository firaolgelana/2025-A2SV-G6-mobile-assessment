import 'dart:convert';

import 'package:chat_app/features/chat/data/models/chat_models.dart';
import 'package:chat_app/features/chat/data/models/message_models.dart';
import 'package:chat_app/features/chat/domain/entities/chat.dart';
import 'package:chat_app/features/chat/domain/entities/message.dart';
import 'package:dartz/dartz.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class ChatLocalDataSource {
  Future<Unit> cacheChats(List<Chat> chats);

  Future<List<Chat>> getCachedChats();

  Future<Unit> cacheChatMessages(String chatId, List<Message> messages);

  Future<List<Message>> getCachedChatMessages(String chatId);

  Future<Unit> deleteCachedChat(String chatId);

  Future<Unit> clearAllChats();
}

class ChatLocalDataSourceImpl implements ChatLocalDataSource {
  final SharedPreferences sharedPreferences;

  ChatLocalDataSourceImpl(this.sharedPreferences);

  static const String cachedChatsKey = 'CACHED_CHATS';
  static const String cachedMessagesKeyPrefix = 'CACHED_MESSAGES_';

  @override
  Future<Unit> cacheChats(List<Chat> chats) async {
    final chatJsonList = chats.map((chat) => ChatModels.fromEntity(chat).toJson()).toList();
    final jsonString = json.encode(chatJsonList);
    await sharedPreferences.setString(cachedChatsKey, jsonString);
    return unit;
  }

  @override
  Future<List<Chat>> getCachedChats() async {
    final jsonString = sharedPreferences.getString(cachedChatsKey);
    if (jsonString != null) {
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((json) => ChatModels.fromJson(json)).toList();
    } else {
      return [];
    }
  }

  @override
  Future<Unit> cacheChatMessages(String chatId, List<Message> messages) async {
    final messageJsonList = messages.map((msg) => MessageModels.fromEntity(msg).toJson()).toList();
    final jsonString = json.encode(messageJsonList);
    await sharedPreferences.setString('$cachedMessagesKeyPrefix$chatId', jsonString);
    return unit;
  }

  @override
  Future<List<Message>> getCachedChatMessages(String chatId) async {
    final jsonString = sharedPreferences.getString('$cachedMessagesKeyPrefix$chatId');
    if (jsonString != null) {
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((json) => MessageModels.fromJson(json)).toList();
    } else {
      return [];
    }
  }

  @override
  Future<Unit> deleteCachedChat(String chatId) async {
    await sharedPreferences.remove('$cachedMessagesKeyPrefix$chatId');
    return unit;
  }

  @override
  Future<Unit> clearAllChats() async {
    await sharedPreferences.remove(cachedChatsKey);
    // Remove all messages for each chat if needed
    final keysToRemove = sharedPreferences.getKeys()
        .where((key) => key.startsWith(cachedMessagesKeyPrefix))
        .toList();
    for (final key in keysToRemove) {
      await sharedPreferences.remove(key);
    }
    return unit;
  }
}
