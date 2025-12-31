import 'message.dart';
import 'user.dart';

class Chat {
  final String id;
  final User user;
  final List<Message> messages;
  DateTime? lastMessageTime;

  Chat({
    required this.id,
    required this.user,
    required this.messages,
    this.lastMessageTime,
  });

  String get lastMessage {
    if (messages.isEmpty) return '';
    return messages.last.text;
  }

  void addMessage(Message message) {
    messages.add(message);
    lastMessageTime = message.timestamp;
  }
}

