import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart'; // Import Provider
import '../models/chat_message.dart';
import '../providers/chat_provider.dart'; // Import ChatProvider

class ChatBubble extends StatelessWidget {
  final ChatMessage message;
  const ChatBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    bool isUser = message.sender == 'user';
    final theme = Theme.of(context);
    final bubbleColor =
        isUser ? theme.colorScheme.primary : theme.colorScheme.secondary;
    final textColor =
        isUser ? theme.colorScheme.onPrimary : theme.colorScheme.onSecondary;

    // --- NEW ---
    // Get the font size from the provider
    final fontSize = Provider.of<ChatProvider>(context).fontSize;
    // --- END NEW ---

    return Row(
      mainAxisAlignment:
          isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        GestureDetector(
          onLongPress: () {
            Clipboard.setData(ClipboardData(text: message.message));
            HapticFeedback.mediumImpact();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Copied to clipboard!'),
                duration: Duration(seconds: 1),
              ),
            );
          },
          child: Container(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.7,
            ),
            margin: const EdgeInsets.symmetric(vertical: 4.0),
            padding: const EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: bubbleColor,
              borderRadius: BorderRadius.circular(12.0),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x1A000000),
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            // --- MODIFIED ---
            // Pass the font size to the message content
            child: _buildMessageContent(message.message, textColor, fontSize),
            // --- END MODIFIED ---
          ),
        ),
      ],
    );
  }

  Widget _buildMessageContent(
      String message, Color textColor, double fontSize) {
    List<TextSpan> spans = [];
    final re = RegExp(r'(\*\*(.*?)\*\*|\*(.*?)\*)');
    message.splitMapJoin(
      re,
      onMatch: (m) {
        if (m.group(2) != null) {
          spans.add(
            TextSpan(
              text: m.group(2),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          );
        } else if (m.group(3) != null) {
          spans.add(
            TextSpan(
              text: m.group(3),
              style: const TextStyle(fontStyle: FontStyle.italic),
            ),
          );
        }
        return '';
      },
      onNonMatch: (n) {
        spans.add(TextSpan(text: n));
        return '';
      },
    );

    return RichText(
      text: TextSpan(
        style: TextStyle(
          color: textColor,
          // --- MODIFIED ---
          fontSize: fontSize, // Apply font size here
          // --- END MODIFIED ---
        ),
        children: spans,
      ),
    );
  }
}
