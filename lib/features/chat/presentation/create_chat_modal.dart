import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'chat_bloc.dart';
import 'chat_event.dart';

class CreateChatModal extends StatelessWidget {
  final String userId;
  const CreateChatModal({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create Chat'),
      content: const Text('Do you want to start a chat with this user?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            context.read<ChatBloc>().add(CreatePrivateChat(userId));
            Navigator.pop(context);
          },
          child: const Text('Create'),
        ),
      ],
    );
  }
}
