part of 'chat_bloc.dart';

@immutable
sealed class ChatState extends Equatable {}

final class ChatInitial extends ChatState {
  @override
  List<Object?> get props => [];
}

class LoadingState extends ChatState {
  @override
  List<Object?> get props => [];
}
class UsersLoadingState extends ChatState {
  @override
  List<Object?> get props => [];
}

class UsersLoadedState extends ChatState {
  final List<User> users;
  UsersLoadedState(this.users);
  @override
  List<Object?> get props => [users];
}

class LoadedAllChatsState extends ChatState {
  final List<Chat> chats;
  LoadedAllChatsState(this.chats);
  @override
  List<Object?> get props => [chats];
}

class LoadedSingleChatState extends ChatState {
  final Chat chat;
  LoadedSingleChatState(this.chat);
  @override
  List<Object?> get props => [chat];
}

class LoadedAllMessagesState extends ChatState {
  final List<Message> messages;
  LoadedAllMessagesState(this.messages);
  @override
  List<Object?> get props => [messages];
}

class ChatErrorState extends ChatState {
  final String message;
  ChatErrorState(this.message);

  @override
  List<Object?> get props => [message];
}
class UsersErrorState extends ChatState {
  final String message;
  UsersErrorState(this.message);

  @override
  List<Object?> get props => [message];
}

class LoadedChatState extends ChatState {
  LoadedChatState();
  @override
  List<Object?> get props => [];
}
