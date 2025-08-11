class Message {
  final String id;
  final String chatId;
  final String senderId;
  final String content;
  final String type; // e.g., "text", "image", "video"
  final DateTime createdAt;
  final bool isRead;

  Message({
    required this.id,
    required this.chatId,
    required this.senderId,
    required this.content,
    required this.type,
    required this.createdAt,
    required this.isRead,
  });
}
