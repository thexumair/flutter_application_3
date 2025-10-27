import 'package:hive/hive.dart';

// This line tells build_runner to generate the .g.dart file
part 'chat_message.g.dart';

@HiveType(typeId: 0)
class ChatMessage extends HiveObject {
  @HiveField(0)
  final String sender;

  @HiveField(1)
  final String message;

  // This is the new field build_runner is looking for
  @HiveField(2)
  final DateTime timestamp;

  ChatMessage({
    required this.sender,
    required this.message,
    required this.timestamp, // Add this to the constructor
  });
}
