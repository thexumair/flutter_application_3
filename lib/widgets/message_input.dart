import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../providers/chat_provider.dart';

class MessageInput extends StatefulWidget {
  const MessageInput({super.key});

  @override
  State<MessageInput> createState() => _MessageInputState();
}

class _MessageInputState extends State<MessageInput> {
  final TextEditingController _textController = TextEditingController();
  bool _canSend = false;

  @override
  void initState() {
    super.initState();
    _textController.addListener(() {
      setState(() {
        _canSend = _textController.text.trim().isNotEmpty;
      });
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final messageText = _textController.text.trim();
    if (messageText.isEmpty) return;

    Provider.of<ChatProvider>(context, listen: false).sendMessage(messageText);

    _textController.clear();
    HapticFeedback.lightImpact();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // --- NEW ---
    // Get the font size
    final fontSize = Provider.of<ChatProvider>(context).fontSize;
    // --- END NEW ---

    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: theme.appBarTheme.backgroundColor,
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _textController,
                onSubmitted: (_) => _sendMessage(),
                // --- MODIFIED ---
                // Apply font size to typed text
                style: TextStyle(
                  color: theme.colorScheme.onSurface,
                  fontSize: fontSize,
                ),
                // --- END MODIFIED ---
                decoration: InputDecoration(
                  hintText: 'Type your message...',
                  // --- MODIFIED ---
                  // Apply font size to hint text
                  hintStyle: TextStyle(
                    color: theme.hintColor,
                    fontSize: fontSize,
                  ),
                  // --- END MODIFIED ---
                  filled: true,
                  fillColor: theme.scaffoldBackgroundColor,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 12.0,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide(color: theme.colorScheme.outline),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide(
                      color: theme.colorScheme.primary,
                      width: 2.0,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide(color: theme.colorScheme.outline),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            AnimatedOpacity(
              duration: const Duration(milliseconds: 150),
              opacity: _canSend ? 1.0 : 0.5,
              child: IconButton(
                icon: const Icon(Icons.send_rounded),
                iconSize: 28,
                color: theme.colorScheme.primary,
                onPressed: _canSend ? _sendMessage : null,
                tooltip: 'Send',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
