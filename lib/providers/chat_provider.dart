import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../models/chat_message.dart';
import '../services/api_service.dart';

class ChatProvider with ChangeNotifier {
  late Box<ChatMessage> _chatBox;
  final ApiService _apiService = ApiService();

  late Box _settingsBox;

  // Theme state
  late ThemeMode _themeMode;
  ThemeMode get themeMode => _themeMode;

  // --- NEW ---
  // Font size state
  late double _fontSize;
  double get fontSize => _fontSize;
  // --- END NEW ---

  ChatProvider({
    required ThemeMode initialThemeMode,
    required double initialFontSize, // Get font size in constructor
    required Box settingsBox,
  }) {
    _themeMode = initialThemeMode;
    _fontSize = initialFontSize; // Initialize font size
    _settingsBox = settingsBox;
  }

  List<ChatMessage> get messages => _chatBox.values.toList();
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> initialize() async {
    _chatBox = await Hive.openBox<ChatMessage>('chat_box');
    notifyListeners();
  }

  Future<void> toggleTheme(ThemeMode mode) async {
    _themeMode = mode;
    await _settingsBox.put('themeMode', mode.name);
    notifyListeners();
  }

  // --- NEW ---
  // Function to change and save the font size
  Future<void> setFontSize(double newSize) async {
    _fontSize = newSize;
    await _settingsBox.put('fontSize', newSize);
    notifyListeners();
  }
  // --- END NEW ---

  Future<void> sendMessage(String messageText) async {
    _isLoading = true;
    final userMessage = ChatMessage(
      sender: 'user',
      message: messageText,
      timestamp: DateTime.now(),
    );
    await _addMessageToBox(userMessage);

    final contextHistory = _chatBox.values
        .map((msg) => {
              "role": msg.sender,
              "parts": [
                {"text": msg.message}
              ],
            })
        .toList();

    try {
      final modelResponse = await _apiService.generateContent(contextHistory);
      final botMessage = ChatMessage(
        sender: 'model',
        message: modelResponse,
        timestamp: DateTime.now(),
      );
      await _addMessageToBox(botMessage);
    } catch (e) {
      final errorMessage = ChatMessage(
        sender: 'model',
        message:
            'Sorry, I am having trouble connecting. Please try again later.',
        timestamp: DateTime.now(),
      );
      await _addMessageToBox(errorMessage);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _addMessageToBox(ChatMessage message) async {
    await _chatBox.add(message);
    notifyListeners();
  }

  Future<void> clearChat() async {
    await _chatBox.clear();
    notifyListeners();
  }
}
