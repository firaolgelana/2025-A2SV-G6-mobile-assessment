import 'package:chat_app/features/chat/domain/entities/message.dart';

class MessageModels extends Message {
  MessageModels({
    required super.id,
    required super.chatId,
    required super.senderId,
    required super.content,
    required super.type,
    required super.createdAt,
    required super.isRead,
  });

  factory MessageModels.fromEntity(Message message) {
    return MessageModels(
      id: message.id,
      chatId: message.chatId,
      senderId: message.senderId,
      content: message.content,
      type: message.type,
      createdAt: message.createdAt,
      isRead: message.isRead,
    );
  }

  factory MessageModels.fromJson(Map<String, dynamic> json) {
    return MessageModels(
      id: json['id'],
      chatId: json['chatId'],
      senderId: json['senderId'],
      content: json['content'],
      type: json['type'],
      createdAt: json['createdAt'],
      isRead: json['isRead'],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'chatId': chatId,
      'senderId': senderId,
      'content': content,
      'type': type,
      'createdAt': createdAt,
      'isRead': isRead,
    };
  }
}
