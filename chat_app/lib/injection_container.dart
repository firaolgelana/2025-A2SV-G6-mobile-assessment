import 'package:chat_app/core/network/network_info.dart';
import 'package:chat_app/core/utils/api_client_helper.dart';
import 'package:chat_app/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:chat_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:chat_app/features/auth/data/repositories/user_repository_impl.dart';
import 'package:chat_app/features/auth/domain/repositories/user_repository.dart';
import 'package:chat_app/features/auth/domain/usecases/login.dart';
import 'package:chat_app/features/auth/domain/usecases/logout.dart';
import 'package:chat_app/features/auth/domain/usecases/sign_up.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:chat_app/features/chat/data/datasources/chat_local_data_source.dart';
import 'package:chat_app/features/chat/data/datasources/chat_remote_data_source.dart';
import 'package:chat_app/features/chat/data/repositories/chat_repository_imp.dart';
import 'package:chat_app/features/chat/domain/repositories/chat_repository.dart';
import 'package:chat_app/features/chat/domain/usecases/delete_chat.dart';
import 'package:chat_app/features/chat/domain/usecases/get_chat_messages.dart';
import 'package:chat_app/features/chat/domain/usecases/get_users.dart';
import 'package:chat_app/features/chat/domain/usecases/initiate_chat.dart';
import 'package:chat_app/features/chat/domain/usecases/view_my_chat_by_id.dart';
import 'package:chat_app/features/chat/domain/usecases/view_my_chats.dart';
import 'package:chat_app/features/chat/presentation/bloc/chat_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;
Future<void> init() async {
  // Features - Auth
  // Bloc
  sl.registerFactory(
    () =>
        AuthBloc(loginUseCase: sl(), logoutUseCase: sl(), signUpUseCase: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => Login(sl()));
  sl.registerLazySingleton(() => Logout(sl()));
  sl.registerLazySingleton(() => SignUp(sl()));

  // Repository
  sl.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(
      localDataSource: sl(),
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(sharedPreferences: sl()),
  );
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(apiClientHelper: sl()),
  );

  // Core
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));
  sl.registerLazySingleton(() => ApiClientHelper(sl()));
  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);
  sl.registerLazySingleton<InternetConnectionChecker>(
    () => InternetConnectionChecker.createInstance(),
  );
  sl.registerLazySingleton<http.Client>(() => http.Client());

  //features - chat
  //bloc
  sl.registerFactory(
    () => ChatBloc(
      deleteChat: sl(),
      getChatMessages: sl(),
      initiateChat: sl(),
      viewMyChat: sl(),
      viewMyChats: sl(),
      getUsers: sl(),
    ),
  );

  // usecases
  sl.registerLazySingleton(() => DeleteChat(sl()));
  sl.registerLazySingleton(() => GetChatMessages(sl()));
  sl.registerLazySingleton(() => InitiateChat(sl()));
  sl.registerLazySingleton(() => ViewMyChatById(sl()));
  sl.registerLazySingleton(() => ViewMyChats(sl()));
  sl.registerLazySingleton(() => GetUsers(sl()));

  //repositories
  sl.registerLazySingleton<ChatRepository>(
    () => ChatRepositoryImp(
      localDataSource: sl(),
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  //datasources

  sl.registerLazySingleton<ChatLocalDataSource>(
    () => ChatLocalDataSourceImpl(sl()),
  );

  sl.registerLazySingleton<ChatRemoteDataSource>(
    () => ChatRemoteDataSourceImp(sl()),
  );
}
