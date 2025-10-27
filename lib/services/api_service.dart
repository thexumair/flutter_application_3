import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:async';

class ApiService {
  // This is the method that chat_provider.dart is looking for.
  Future<String> generateContent(List<Map<String, dynamic>> chatHistory) async {
    // Note: It's highly recommended to move this key to a secure
    // location (like an environment variable) and not hardcode it.
    const apiKey = "AIzaSyCr1jfPoPXpm4ztOOCC3Ns8n1OjuLdyrC0";
    final url = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-preview-09-2025:generateContent?key=$apiKey',
    );

    final payload = {
      "contents": chatHistory,
    };

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(payload),
      );

      if (response.statusCode == 200) {
        final result = json.decode(response.body);
        if (result['candidates'] != null && result['candidates'].isNotEmpty) {
          // Successfully return the model's text response
          return result['candidates'][0]['content']['parts'][0]['text'];
        } else {
          // Handle cases where the API returns 200 but no valid response
          throw Exception('Empty or invalid response structure from API');
        }
      } else {
        // Handle non-200 responses (like 400, 404, 500, etc.)
        final errorData = json.decode(response.body);
        final errorMessage =
            errorData['error']?['message'] ?? 'Failed to get response.';
        throw Exception('Error from API: $errorMessage');
      }
    } catch (e) {
      // Handle network errors or other exceptions
      throw Exception('Failed to connect to API: $e');
    }
  }
}
