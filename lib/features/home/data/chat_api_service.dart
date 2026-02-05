import 'gemini_api_service.dart';

/// Simple facade that uses [GeminiApiService] under the hood.
///
/// The rest of the app can keep calling [sendMessage] on this class
/// without knowing about Gemini details.
class ChatApiService {
  final GeminiApiService _geminiApiService = GeminiApiService();

  Future<String> sendMessage(String userMessage) {
    return _geminiApiService.sendMessage(userMessage);
  }
}
