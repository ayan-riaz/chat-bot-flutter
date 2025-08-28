import 'package:flutter/material.dart';
import 'package:dash_chat_2/dash_chat_2.dart';
import 'ai_service.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ChatUser me = ChatUser(id: "1", firstName: "You");
  final ChatUser bot = ChatUser(id: "2", firstName: "AI Bot");

  List<ChatMessage> messages = [];

  Future<void> sendMessage(ChatMessage m) async {
    setState(() {
      messages.insert(0, m);
    });

    final response = await OpenRouterService.getResponse(m.text);
    final botReply = ChatMessage(
      user: bot,
      createdAt: DateTime.now(),
      text: response,
    );

    setState(() {
      messages.insert(0, botReply);
    });
    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AI Chatbot")),
      body: DashChat(
        currentUser: me,
        messages: messages,
        onSend: sendMessage,
      ),
    );
  }
}
