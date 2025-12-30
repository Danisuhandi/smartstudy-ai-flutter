import 'package:flutter/material.dart';
import 'package:tugas_ai_23312023/core/witgets/chat_bubble.dart';
import 'package:tugas_ai_23312023/core/witgets/chat_input.dart';
import '../../models/chat_message.dart';
import 'chat_controller.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _controller = TextEditingController();
  final ChatController _chatController = ChatController();
  final List<ChatMessage> messages = [];

  void sendMessage() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      messages.add(ChatMessage(message: text, isUser: true));
    });

    _controller.clear();

    final aiMessage = await _chatController.sendMessage(text);

    setState(() {
      messages.add(aiMessage);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SmartStudy AI")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return ChatBubble(message: messages[index]);
              },
            ),
          ),
          ChatInput(
            controller: _controller,
            onSend: sendMessage,
          ),
        ],
      ),
    );
  }
}
