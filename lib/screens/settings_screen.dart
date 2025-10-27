import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/chat_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  // Helper function to get font size label
  String _getFontSizeLabel(double size) {
    if (size <= 13) return 'Small';
    if (size <= 16) return 'Normal';
    return 'Large';
  }

  @override
  Widget build(BuildContext context) {
    final chatProvider = Provider.of<ChatProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 0.0),
            child: Text(
              'Theme',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
          ),
          RadioListTile<ThemeMode>(
            title: const Text('System Default'),
            value: ThemeMode.system,
            groupValue: chatProvider.themeMode,
            onChanged: (ThemeMode? value) {
              if (value != null) {
                chatProvider.toggleTheme(value);
              }
            },
          ),
          RadioListTile<ThemeMode>(
            title: const Text('Light'),
            value: ThemeMode.light,
            groupValue: chatProvider.themeMode,
            onChanged: (ThemeMode? value) {
              if (value != null) {
                chatProvider.toggleTheme(value);
              }
            },
          ),
          RadioListTile<ThemeMode>(
            title: const Text('Dark'),
            value: ThemeMode.dark,
            groupValue: chatProvider.themeMode,
            onChanged: (ThemeMode? value) {
              if (value != null) {
                chatProvider.toggleTheme(value);
              }
            },
          ),

          // --- NEW FONT SLIDER UI ---
          const Divider(),
          Padding(
            padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 0.0),
            child: Text(
              'Font Size',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
          ),
          Slider(
            value: chatProvider.fontSize,
            min: 12.0, // Smallest font size
            max: 18.0, // Largest font size
            divisions: 6, // Creates steps (12, 13, 14, 15, 16, 17, 18)
            label: _getFontSizeLabel(chatProvider.fontSize),
            onChanged: (double value) {
              chatProvider.setFontSize(value);
            },
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Small', style: Theme.of(context).textTheme.bodySmall),
                Text('Large', style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          // --- END NEW UI ---
        ],
      ),
    );
  }
}
