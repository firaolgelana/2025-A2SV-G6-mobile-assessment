import 'package:bloc/bloc.dart';
import 'package:chat_app/features/auth/domain/entities/user.dart';
import 'package:chat_app/features/chat/domain/entities/chat.dart';
import 'package:chat_app/features/chat/domain/entities/message.dart';
import 'package:chat_app/features/chat/domain/usecases/delete_chat.dart';
import 'package:chat_app/features/chat/domain/usecases/get_chat_messages.dart';
import 'package:chat_app/features/chat/domain/usecases/get_users.dart';
import 'package:chat_app/features/chat/domain/usecases/initiate_chat.dart';
import 'package:chat_app/features/chat/domain/usecases/view_my_chat_by_id.dart';
import 'package:chat_app/features/chat/domain/usecases/view_my_chats.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'chat_event.dart';
part 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final DeleteChat deleteChat;
  final GetChatMessages getChatMessages;
  final InitiateChat initiateChat;
  final ViewMyChatById viewMyChat;
  final ViewMyChats viewMyChats;
  final GetUsers getUsers;
  ChatBloc({
    required this.deleteChat,
    required this.getChatMessages,
    required this.initiateChat,
    required this.viewMyChat,
    required this.viewMyChats,
    required this.getUsers,
  }) : super(ChatInitial()) {
    on<GetAllChatsEvent>(_onGetAllChats);
    on<DeleteChatEvent>(_onDeleteChat);
    on<GetChatEvent>(_onGetChat);
    on<InitiateChatEvent>(_onInitiateChat);
    // on<GetChatMessagesEvent>(_onGetChatMessages);
    on<GetUsersEvent>(_onGetUsers);
  }

  void _onGetAllChats(GetAllChatsEvent event, Emitter<ChatState> emit) async {
    emit(LoadingState());
    final result = await viewMyChats(event.token);
    result.fold(
      (failure) => emit(ChatErrorState(failure.message)),
      (chats) => emit(LoadedAllChatsState(chats)),
    );
  }

  void _onDeleteChat(DeleteChatEvent event, Emitter<ChatState> emit) async {
    emit(LoadingState());
    final result = await deleteChat(event.chatId, event.token);
    result.fold(
      (failure) => emit(ChatErrorState(failure.message)),
      (_) => emit(LoadingState()),
    );
  }

  void _onGetChat(GetChatEvent event, Emitter<ChatState> emit) async {
    emit(LoadingState());
    final result = await viewMyChat(event.chatId, event.token);
    result.fold(
      (failure) => emit(ChatErrorState(failure.message)),
      (chat) => emit(LoadedSingleChatState(chat)),
    );
  }

  void _onInitiateChat(InitiateChatEvent event, Emitter<ChatState> emit) async {
    emit(LoadingState());
    final result = await initiateChat(event.chat, event.token);
    result.fold(
      (failure) => emit(ChatErrorState(failure.message)),
      (_) => emit(LoadedChatState()),
    );
  }

  // void _onGetChatMessages(GetChatMessagesEvent event, Emitter<ChatState> emit) async {
  //   emit(LoadingState());
  //   final result = await viewMyChat(event.chatId, token);
  //   result.fold(
  //     (failure) => emit(ChatErrorState(failure.message)),
  //     (chat) => emit(LoadedAllMessagesState(chat)),
  //   )
  // }
  void _onGetUsers(GetUsersEvent event, Emitter<ChatState> emit) async {
    emit(LoadingState());
    final result = await getUsers(event.token);
    result.fold(
      (failure) => emit(ChatErrorState(failure.message)),
      (users) => emit(UsersLoadedState(users)),
    );
  }
}
