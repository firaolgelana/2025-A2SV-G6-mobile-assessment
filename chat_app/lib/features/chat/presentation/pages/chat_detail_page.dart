import 'dart:convert';
import 'package:chat_app/features/chat/presentation/widgets/message_bubble.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ChatDetailPage extends StatefulWidget {
  final String otherUserId;
  final String otherUserName;
  final String token;
  final String currentUserId; 
  const ChatDetailPage({
    super.key,
    required this.otherUserId,
    required this.otherUserName,
    required this.token,
    required this.currentUserId,
  });

  @override
  State<ChatDetailPage> createState() => _ChatDetailPageState();
}

class _Message {
  final String content;
  final String senderId;
  final DateTime createdAt;
  final bool isMe;

  _Message({
    required this.content,
    required this.senderId,
    required this.createdAt,
    required this.isMe,
  });
}

class _ChatDetailPageState extends State<ChatDetailPage> {
  bool _loading = true;
  String? _chatId; // store chat id from API
  String? _error;

  final List<_Message> _messages = [];
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _initiateChat();
  }

  Future<void> _initiateChat() async {
    final url = Uri.parse(
        'https://g5-flutter-learning-path-be-tvum.onrender.com/api/v3/chats');
    try {
      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer ${widget.token}',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'userId': widget.otherUserId,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        final chatData = data['data'];
        setState(() {
          _chatId = chatData['_id'] ?? 'unknown_chat_id';
          _loading = false;
        });
      } else {
        setState(() {
          _error = 'Failed to initiate chat: ${response.statusCode}';
          _loading = false;
        });
      }
    } catch (e) {
      setState(() {
        _error = 'Error initiating chat: $e';
        _loading = false;
      });
    }
  }

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(
        _Message(
          content: text,
          senderId: widget.currentUserId,
          createdAt: DateTime.now(),
          isMe: true,
        ),
      );
    });

    _controller.clear();
    // TODO: send message to backend
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.otherUserName)),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_error != null) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.otherUserName)),
        body: Center(child: Text(_error!)),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(widget.otherUserName)),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return MessageBubble(
                  message: msg.content,
                  isMe: msg.isMe,
                  timestamp: msg.createdAt,
                );
              },
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: const InputDecoration(
                        hintText: 'Type a message',
                        border: OutlineInputBorder(),
                      ),
                      onSubmitted: (_) => _sendMessage(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.send, color: Colors.blue),
                    onPressed: _sendMessage,
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
