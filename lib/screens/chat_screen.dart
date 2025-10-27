import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart'; // Import for haptics

// --- FIX: Using relative imports ---
import '../providers/chat_provider.dart';
import '../widgets/chat_bubble.dart';
import '../widgets/message_input.dart';
import '../widgets/pulsing_dot.dart';
import '../widgets/typing_indicator.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Scroll to bottom after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToBottom();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Listen to the provider
    final chatProvider = Provider.of<ChatProvider>(context);
    final messages = chatProvider.messages;

    // Scroll to bottom when new messages are added or loading state changes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToBottom();
    });

    return Scaffold(
      // --- FIX: Removed hard-coded backgroundColor ---
      // backgroundColor: const Color(0xFFF3F4F6),
      // --- END FIX ---
      appBar: AppBar(
        title: const Row(
          children: [
            Text(
              'AI Chatbot',
              style: TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(width: 8),
            PulsingDot(),
          ],
        ),
        actions: [
          // Clear Chat Button
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            tooltip: 'Clear Chat',
            onPressed: () {
              // Show a confirmation dialog
              showDialog(
                context: context,
                builder: (BuildContext dialogContext) {
                  return AlertDialog(
                    title: const Text('Clear Chat?'),
                    content: const Text(
                        'Are you sure you want to delete this chat history? This action cannot be undone.'),
                    actions: [
                      TextButton(
                        child: const Text('Cancel'),
                        onPressed: () {
                          Navigator.of(dialogContext).pop(); // Close the dialog
                        },
                      ),
                      TextButton(
                        child: const Text(
                          'Clear',
                          style: TextStyle(color: Colors.red),
                        ),
                        onPressed: () {
                          Provider.of<ChatProvider>(context, listen: false)
                              .clearChat();
                          Navigator.of(dialogContext).pop(); // Close the dialog
                          // Haptic feedback
                          HapticFeedback.mediumImpact();
                        },
                      ),
                    ],
                  );
                },
              );
            },
          ),
          // Settings Button
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Settings',
            onPressed: () {
              Navigator.pushNamed(context, '/settings');
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Chat Container
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16.0),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final message = messages[index];
                return ChatBubble(message: message);
              },
            ),
          ),

          // Loading Indicator
          if (chatProvider.isLoading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8.0),
              child: Center(
                child: TypingIndicator(),
              ),
            ),

          // Input Area
          const MessageInput(),
        ],
      ),
    );
  }
}
