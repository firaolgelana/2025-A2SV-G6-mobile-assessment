part of 'chat_bloc.dart';

@immutable
sealed class ChatEvent extends Equatable {
  const ChatEvent();
}

class GetUsersEvent extends ChatEvent {
  final String token;
  const GetUsersEvent(this.token);
  @override
  List<Object?> get props => [token];
}

class GetAllChatsEvent extends ChatEvent {
  final String token;
  const GetAllChatsEvent(this.token);
  @override
  List<Object?> get props => [];
}

class DeleteChatEvent extends ChatEvent {
  final String token;
  final String chatId;
  const DeleteChatEvent(this.token, this.chatId);

  @override
  List<Object?> get props => [token, chatId];
}

class GetChatEvent extends ChatEvent {
  final String chatId;
  final String token;
  const GetChatEvent(this.token, this.chatId);

  @override
  List<Object?> get props => [chatId];
}

class InitiateChatEvent extends ChatEvent {
  final String token;
  final Chat chat;
  const InitiateChatEvent(this.token, this.chat);
  @override
  List<Object?> get props => [];
}

class GetChatMessagesEvent extends ChatEvent {
  final String token;
  final List<Message> message;
  const GetChatMessagesEvent(this.token, this.message);

  @override
  List<Object?> get props => [message];
}
