import 'package:flutter/widgets.dart';
import '../models/user.dart';
import '../models/chat.dart';
import '../models/message.dart';
import '../services/api_service.dart';

class ChatProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  final List<User> _users = [];
  final Map<String, Chat> _chats = {};
  final Map<String, ScrollController> _scrollControllers = {};

  List<User> get users => _users;
  List<Chat> get chats => _chats.values.toList()
    ..sort((a, b) {
      final aTime = a.lastMessageTime ?? DateTime(1970);
      final bTime = b.lastMessageTime ?? DateTime(1970);
      return bTime.compareTo(aTime);
    });

  ScrollController? getScrollController(String key) {
    if (!_scrollControllers.containsKey(key)) {
      _scrollControllers[key] = ScrollController();
    }
    return _scrollControllers[key];
  }

  void addUser(String name) {
    if (name.trim().isEmpty) return;
    
    final user = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name.trim(),
    );
    
    _users.add(user);
    _chats[user.id] = Chat(
      id: user.id,
      user: user,
      messages: [],
    );
    
    notifyListeners();
  }

  Chat? getChat(String userId) {
    return _chats[userId];
  }

  Future<void> sendMessage(String userId, String text) async {
    if (text.trim().isEmpty) return;

    final chat = _chats[userId];
    if (chat == null) return;

    // Add sender message
    final senderMessage = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text.trim(),
      senderId: 'current_user',
      receiverId: userId,
      timestamp: DateTime.now(),
      isSender: true,
    );

    chat.addMessage(senderMessage);
    notifyListeners();

    try {
      final receiverText = await _apiService.fetchRandomMessage();
      final receiverMessage = Message(
        id: (DateTime.now().millisecondsSinceEpoch + 1).toString(),
        text: receiverText,
        senderId: userId,
        receiverId: 'current_user',
        timestamp: DateTime.now(),
        isSender: false,
      );

      chat.addMessage(receiverMessage);
      notifyListeners();
    } catch (e) {
      // Handle error silently or show error message
    }
  }

  @override
  void dispose() {
    for (var controller in _scrollControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }
}

