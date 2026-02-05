import 'package:dio/dio.dart';

// TODO: Do NOT commit your real key. Replace this with a safe value (e.g. from .env).
const String GEMINI_API_KEY = 'AIzaSyAs1KGDK75GeQ6Y7j6cV13MKQPTtklvNls';

class GeminiApiService {
  // Base URL for the Gemini REST API (without the endpoint part)
  static const String _baseUrl =
      'https://generativelanguage.googleapis.com/v1beta';

  // Configure Dio once with baseUrl and common headers
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: _baseUrl,
      headers: {
        // Important: tell Gemini we are sending JSON
        'Content-Type': 'application/json',
        'x-goog-api-key': GEMINI_API_KEY,
      },
      responseType: ResponseType.json,
    ),
  );

  // Public method used by the rest of the app
  Future<String> sendMessage(String userMessage) async {
    try {
      final response = await _dio.post(
        // Endpoint for generating content from text
        '/models/gemini-3-flash-preview:generateContent',
        data: {
          // Simple text input, as recommended by Gemini docs
          'contents': [
            {
              'parts': [
                {
                  'text': userMessage,
                }
              ],
            }
          ],
        },
      );

      // Check both status code and that we actually got some data back
      if (response.statusCode == 200 && response.data != null) {
        final data = response.data;

        // Defensive parsing: never assume the structure is always correct
        if (data is Map<String, dynamic>) {
          final candidates = data['candidates'];
          if (candidates is List && candidates.isNotEmpty) {
            final firstCandidate = candidates.first;
            if (firstCandidate is Map<String, dynamic>) {
              final content = firstCandidate['content'];
              if (content is Map<String, dynamic>) {
                final parts = content['parts'];
                if (parts is List && parts.isNotEmpty) {
                  // Look for the first non-empty text part
                  for (final part in parts) {
                    if (part is Map<String, dynamic>) {
                      final text = part['text'];
                      if (text is String && text.isNotEmpty) {
                        return text; // Safe text returned
                      }
                    }
                  }
                }
              }
            }
          }
        }

        // If we reach here, the response did not contain usable text
        print('Gemini response had no usable text: ${response.data}');
        return 'No response';
      } else {
        // Non-200 status: log details to understand the issue
        print(
          'Gemini error status: ${response.statusCode}, body: ${response.data}',
        );
        return 'Sorry, I could not get a response. (Code: ${response.statusCode})';
      }
    } on DioException catch (e) {
      // Dio-specific errors: log real error response for debugging
      print('DioException when calling Gemini: ${e.message}');
      print('Status code: ${e.response?.statusCode}');
      print('Error body: ${e.response?.data}');
      return 'Sorry, I encountered a network error. Please try again.';
    } catch (e) {
      // Any other unexpected error
      print('Unexpected error when calling Gemini: $e');
      return 'Sorry, I encountered an error. Please try again.';
    }
  }
}