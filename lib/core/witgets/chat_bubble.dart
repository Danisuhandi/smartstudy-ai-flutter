import 'package:flutter/material.dart';
import '../../models/chat_message.dart';
import '../constants/app_colors.dart';

class ChatBubble extends StatelessWidget {
  final ChatMessage message;

  const ChatBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment:
          message.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: message.isUser
              ? AppColors.userBubble
              : AppColors.aiBubble,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          message.message,
          style: const TextStyle(fontSize: 14),
        ),
      ),
    );
  }
}
