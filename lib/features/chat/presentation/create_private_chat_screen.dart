import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import '../domain/chat_repository.dart';
import 'chat_detail_bloc.dart';
import 'chat_detail_screen.dart';
import 'chat_detail_event.dart';

class CreatePrivateChatScreen extends StatefulWidget {
  final String userId;
  const CreatePrivateChatScreen({super.key, required this.userId});

  @override
  State<CreatePrivateChatScreen> createState() => _CreatePrivateChatScreenState();
}

class _CreatePrivateChatScreenState extends State<CreatePrivateChatScreen> {
  @override
  void initState() {
    super.initState();
    _createChat();
  }

  Future<void> _createChat() async {
    final repo = GetIt.instance<ChatRepository>();
    final result = await repo.createPrivateChat(widget.userId);
    if (!mounted) return;
    result.fold(
      (failure) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to create chat: $failure')),
        );
        Navigator.of(context).pop();
      },
      (chat) {
        if (!mounted) return;
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => BlocProvider(
              create: (context) => GetIt.instance<ChatDetailBloc>()..add(LoadMessages(chat.id)),
              child: ChatDetailScreen(chatId: chat.id),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
