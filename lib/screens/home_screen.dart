import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:provider/provider.dart';
import '../providers/chat_provider.dart';
import '../widgets/custom_app_bar_switcher.dart';
import '../widgets/user_list_item.dart';
import '../widgets/chat_history_item.dart';
import 'chat_screen.dart';
import 'add_user_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedTab = 0;
  bool _showAppBar = true;
  ScrollController? _usersScrollController;
  ScrollController? _historyScrollController;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _setupScrollListeners();
    });
  }

  void _setupScrollListeners() {
    final chatProvider = Provider.of<ChatProvider>(context, listen: false);
    _usersScrollController = chatProvider.getScrollController('users');
    _historyScrollController = chatProvider.getScrollController('history');

    _usersScrollController?.addListener(_onUsersScroll);
    _historyScrollController?.addListener(_onHistoryScroll);
  }

  void _onUsersScroll() {
    if (_selectedTab != 0) return;
    _updateAppBarVisibility(_usersScrollController);
  }

  void _onHistoryScroll() {
    if (_selectedTab != 1) return;
    _updateAppBarVisibility(_historyScrollController);
  }

  void _updateAppBarVisibility(ScrollController? controller) {
    if (controller == null || !controller.hasClients) return;

    final direction = controller.position.userScrollDirection;
    if (direction == ScrollDirection.reverse) {
      if (_showAppBar) {
        setState(() => _showAppBar = false);
      }
    } else if (direction == ScrollDirection.forward) {
      if (!_showAppBar) {
        setState(() => _showAppBar = true);
      }
    }
  }

  @override
  void dispose() {
    _usersScrollController?.removeListener(_onUsersScroll);
    _historyScrollController?.removeListener(_onHistoryScroll);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chatProvider = Provider.of<ChatProvider>(context);
    final usersScrollController = chatProvider.getScrollController('users');
    final historyScrollController = chatProvider.getScrollController('history');

    // Update references if they changed
    if (_usersScrollController != usersScrollController) {
      _usersScrollController?.removeListener(_onUsersScroll);
      _usersScrollController = usersScrollController;
      _usersScrollController?.addListener(_onUsersScroll);
    }
    if (_historyScrollController != historyScrollController) {
      _historyScrollController?.removeListener(_onHistoryScroll);
      _historyScrollController = historyScrollController;
      _historyScrollController?.addListener(_onHistoryScroll);
    }

    return Scaffold(
      appBar: AppBar(
        title: _showAppBar
            ? CustomAppBarSwitcher(
                selectedIndex: _selectedTab,
                onChanged: (index) {
                  setState(() => _selectedTab = index);
                },
              )
            : null,
        centerTitle: true,
        elevation: 0,
        actions: [
          if (!_showAppBar)
            Center(
              child: CustomAppBarSwitcher(
                selectedIndex: _selectedTab,
                onChanged: (index) {
                  setState(() => _selectedTab = index);
                },
              ),
            ),
          const SizedBox(width: 16),
        ],
      ),
      body: IndexedStack(
        index: _selectedTab,
        children: [
          _buildUsersTab(context, chatProvider, usersScrollController ?? ScrollController()),
          _buildChatHistoryTab(context, chatProvider, historyScrollController ?? ScrollController()),
        ],
      ),
      floatingActionButton: _selectedTab == 0
          ? FloatingActionButton(
              onPressed: () => _showAddUserDialog(context, chatProvider),
              child: const Icon(Icons.add),
            )
          : null,
    );
  }

  Widget _buildUsersTab(
    BuildContext context,
    ChatProvider chatProvider,
    ScrollController scrollController,
  ) {
    final users = chatProvider.users;

    if (users.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.person_add_outlined,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'No users yet',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Tap the + button to add a user',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      controller: scrollController,
      itemCount: users.length,
      itemBuilder: (context, index) {
        final user = users[index];
        return UserListItem(
          user: user,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ChatScreen(userId: user.id),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildChatHistoryTab(
    BuildContext context,
    ChatProvider chatProvider,
    ScrollController scrollController,
  ) {
    final chats = chatProvider.chats;

    if (chats.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.chat_bubble_outline,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'No chat history',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Start a conversation to see history',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      controller: scrollController,
      itemCount: chats.length,
      itemBuilder: (context, index) {
        final chat = chats[index];
        return ChatHistoryItem(
          chat: chat,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ChatScreen(userId: chat.user.id),
              ),
            );
          },
        );
      },
    );
  }

  void _showAddUserDialog(BuildContext context, ChatProvider chatProvider) {
    showDialog(
      context: context,
      builder: (context) => const AddUserDialog(),
    );
  }
}

