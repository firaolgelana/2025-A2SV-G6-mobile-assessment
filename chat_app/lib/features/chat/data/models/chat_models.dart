import 'package:chat_app/features/chat/domain/entities/chat.dart';

class ChatModels extends Chat {
  ChatModels({
    required super.chatId,
    required super.user1,
    required super.user2,
  });

  factory ChatModels.fromEntity(Chat chat) {
    return ChatModels(
      chatId: chat.chatId,
      user1: chat.user1,
      user2: chat.user2,
    );
  }
  factory ChatModels.fromJson(Map<String, dynamic> json) {
    return ChatModels(
      chatId: json['chatId'],
      user1: json['user1'],
      user2: json['user2'],
    );
  }
  Map<String, dynamic> toJson() {
    return {'id': chatId, 'user1': user1, 'user2': user2};
  }
}
