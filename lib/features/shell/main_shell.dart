import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:get_it/get_it.dart';

import '../chat/presentation/chat_bloc.dart';
import '../chat/presentation/chat_event.dart';
import '../../core/api/websocket_client.dart';

class MainShell extends StatefulWidget {
  final Widget child;
  const MainShell({super.key, required this.child});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  void _onTabTapped(int index) {
    if (index == _currentIndex) return;
    setState(() => _currentIndex = index);
    switch (index) {
      case 0:
        context.go('/chats');
        break;
      case 1:
        context.go('/contacts');
        break;
      case 2:
        context.go('/profile');
        break;
    }
  }

  @override
  void initState() {
    super.initState();
    _connectWebSocket();
  }

  void _connectWebSocket() {
    final wsClient = GetIt.instance<WebSocketClient>();
    wsClient.connect();

    wsClient.messages.listen((message) {
      if (message is Map<String, dynamic>) {
        final type = message['type'] as String?;
        if (type == 'new_message') {
          try {
            final chatBloc = GetIt.instance<ChatBloc>();
            if (!chatBloc.isClosed) {
              chatBloc.add(MessageReceived(
                message['chat_id'] as String? ?? '',
                message['message']?['content'] as String? ?? '',
              ));
            }
          } catch (_) {}
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            activeIcon: Icon(Icons.chat_bubble),
            label: 'Chats',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.contacts_outlined),
            activeIcon: Icon(Icons.contacts),
            label: 'Contacts',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
