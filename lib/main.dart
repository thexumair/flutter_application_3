import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'models/chat_message.dart';
// --- FIX: REMOVED THE BAD IMPORT for 'models/chat_message.g.dart' ---
import 'providers/chat_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/settings_screen.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(ChatMessageAdapter()); // This line is correct

  // Open the settings box
  final settingsBox = await Hive.openBox('settings');

  // Load Theme preference
  final themeModeName =
      settingsBox.get('themeMode', defaultValue: 'system') as String;
  final initialThemeMode =
      ThemeMode.values.firstWhere((e) => e.name == themeModeName);

  // Load Font Size preference
  final initialFontSize =
      settingsBox.get('fontSize', defaultValue: 15.0) as double;

  runApp(
    ChangeNotifierProvider(
      create: (context) => ChatProvider(
        initialThemeMode: initialThemeMode,
        initialFontSize: initialFontSize, // Pass the font size
        settingsBox: settingsBox,
      ),
      child: const AIChatApp(),
    ),
  );
}

class AIChatApp extends StatelessWidget {
  const AIChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ChatProvider>(
      builder: (context, chatProvider, child) {
        return MaterialApp(
          title: 'AI Chatbot',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: chatProvider.themeMode,
          debugShowCheckedModeBanner: false,
          initialRoute: '/',
          routes: {
            '/': (context) => const SplashScreen(),
            '/chat': (context) => const ChatScreen(),
            '/settings': (context) => const SettingsScreen(),
          },
        );
      },
    );
  }
}
