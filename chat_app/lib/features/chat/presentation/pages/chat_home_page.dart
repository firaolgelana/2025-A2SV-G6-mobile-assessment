import 'package:chat_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:chat_app/features/auth/presentation/pages/sign_in_page.dart';
import 'package:chat_app/features/chat/presentation/bloc/chat_bloc.dart';
import 'package:chat_app/features/chat/presentation/pages/chat_detail_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ChatHomePage extends StatefulWidget {
  const ChatHomePage({super.key});

  @override
  State<ChatHomePage> createState() => _ChatHomePageState();
}

class _ChatHomePageState extends State<ChatHomePage> {
  @override
  void initState() {
    super.initState();
    _loadTokenAndFetchUsers();
  }

  void _loadTokenAndFetchUsers() async {
    final storage = FlutterSecureStorage();
    final token = await storage.read(key: 'access_token');
    if (!mounted) return;
    if (token != null) {
      context.read<ChatBloc>().add(GetUsersEvent(token));
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is ErrorState) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
            if (state is UserLoggedOutState) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const SignInPage()),
              );
            }
          },
        ),
      ],
      child: BlocBuilder<ChatBloc, ChatState>(
        builder: (context, chatState) {
          if (chatState is UsersLoadingState) {
            return const Center(child: CircularProgressIndicator());
          }
          if (chatState is UsersLoadedState) {
            return Scaffold(
              backgroundColor: Colors.white,
              body: Column(
                children: [
                  const SizedBox(height: 50),
                  Container(
                    height: 200,
                    color: Colors.blue,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: chatState.users.length,
                      itemBuilder: (context, index) {
                        final user = chatState.users[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Column(
                            children: [
                              CircleAvatar(
                                radius: 30,
                                backgroundColor: Colors.blueAccent,
                                child: const Icon(
                                  Icons.person,
                                  size: 30,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 6),
                              SizedBox(
                                width: 60,
                                child: Text(
                                  user.name ?? '',
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  const Divider(height: 1),
                  Expanded(
                    child: ListView.builder(
                      itemCount: chatState.users.length,
                      itemBuilder: (context, index) {
                        final user = chatState.users[index];
                        return ListTile(
                          leading: const CircleAvatar(
                            backgroundColor: Colors.blueAccent,
                            child: Icon(Icons.person, color: Colors.white),
                          ),
                          title: Text(user.name ?? ''),
                          subtitle: Text(user.email),
                          onTap: () async {
                            final storage = const FlutterSecureStorage();
                            final token = await storage.read(
                              key: 'access_token',
                            );
                            final currentUserId = await storage.read(
                              key: 'user_id',
                            );

                            if (token == null || currentUserId == null) {
                              return;
                            }

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ChatDetailPage(
                                  otherUserId: user.id ?? '',
                                  otherUserName: user.name ?? '',
                                  token: token,
                                  currentUserId: currentUserId, 
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
              floatingActionButton: FloatingActionButton(
                onPressed: () {
                  context.read<AuthBloc>().add(UserLogOut());
                },
                child: const Text('logout'),
              ),
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
