import '../../core/services/gemini_service.dart';
import '../../models/chat_message.dart';

class ChatController {
  final GeminiService _service = GeminiService();

  Future<ChatMessage> sendMessage(String text) async {
    final response = await _service.generateResponse(text);
    return ChatMessage(message: response, isUser: false);
  }
}
