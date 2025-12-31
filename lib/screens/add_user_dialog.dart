import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/chat_provider.dart';

class AddUserDialog extends StatefulWidget {
  const AddUserDialog({super.key});

  @override
  State<AddUserDialog> createState() => _AddUserDialogState();
}

class _AddUserDialogState extends State<AddUserDialog> {
  final TextEditingController _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add User'),
      content: TextField(
        controller: _nameController,
        decoration: const InputDecoration(
          hintText: 'Enter user name',
          border: OutlineInputBorder(),
        ),
        autofocus: true,
        onSubmitted: (_) => _addUser(context),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () => _addUser(context),
          child: const Text('Add'),
        ),
      ],
    );
  }

  void _addUser(BuildContext context) {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;

    final chatProvider = Provider.of<ChatProvider>(context, listen: false);
    chatProvider.addUser(name);

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('User added: $name'),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}

