import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'core/di/injection.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/auth_bloc.dart';
import 'features/auth/presentation/auth_event.dart';
import 'features/auth/presentation/auth_state.dart';
import 'features/auth/presentation/login_screen.dart';
import 'features/auth/presentation/register_screen.dart';
import 'features/contacts/presentation/contacts_bloc.dart';
import 'features/contacts/presentation/contacts_event.dart';
import 'features/contacts/presentation/contacts_screen.dart';
import 'features/contacts/presentation/user_search_screen.dart';
import 'features/profile/presentation/profile_bloc.dart';
import 'features/profile/presentation/profile_event.dart';
import 'features/profile/presentation/profile_screen.dart';
import 'features/profile/presentation/edit_profile_screen.dart';
import 'features/chat/presentation/chat_bloc.dart';
import 'features/chat/presentation/chat_event.dart';
import 'features/chat/presentation/chat_list_screen.dart';
import 'features/chat/presentation/chat_detail_bloc.dart';
import 'features/chat/presentation/chat_detail_screen.dart';
import 'features/chat/presentation/chat_detail_event.dart';
import 'features/chat/presentation/create_private_chat_screen.dart';
import 'features/shell/main_shell.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();

  runApp(
    BlocProvider(
      create: (context) => sl<AuthBloc>()..add(AuthCheckEvent()),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'My Messenger',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: AppRouter.router,
    );
  }
}

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/chats',
    redirect: (context, state) {
      final authBloc = sl<AuthBloc>();
      final authState = authBloc.state;
      final isAuth = authState is Authenticated;
      final isAuthRoute =
          state.matchedLocation == '/login' || state.matchedLocation == '/register';

      if (!isAuth && !isAuthRoute) {
        return '/login';
      }
      if (isAuth && isAuthRoute) {
        return '/chats';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: '/chats',
            builder: (context, state) => const _ChatsTab(),
          ),
          GoRoute(
            path: '/contacts',
            builder: (context, state) => const _ContactsTab(),
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const _ProfileTab(),
          ),
        ],
      ),
      GoRoute(
        path: '/chat/:chatId',
        builder: (context, state) {
          final chatId = state.pathParameters['chatId']!;
          return BlocProvider(
            create: (context) => sl<ChatDetailBloc>()..add(LoadMessages(chatId)),
            child: ChatDetailScreen(chatId: chatId),
          );
        },
      ),
      GoRoute(
        path: '/private-chat/:userId',
        builder: (context, state) {
          final userId = state.pathParameters['userId']!;
          return CreatePrivateChatScreen(userId: userId);
        },
      ),
      GoRoute(
        path: '/search',
        builder: (context, state) => BlocProvider.value(
          value: sl<ContactsBloc>(),
          child: const UserSearchScreen(),
        ),
      ),
      GoRoute(
        path: '/profile/edit',
        builder: (context, state) => const EditProfileScreen(),
      ),
    ],
  );
}

class _ChatsTab extends StatefulWidget {
  const _ChatsTab();

  @override
  State<_ChatsTab> createState() => _ChatsTabState();
}

class _ChatsTabState extends State<_ChatsTab> {
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _initialized = true;
      sl<ChatBloc>().add(FetchChats());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<ChatBloc>(),
      child: const ChatListScreen(),
    );
  }
}

class _ContactsTab extends StatefulWidget {
  const _ContactsTab();

  @override
  State<_ContactsTab> createState() => _ContactsTabState();
}

class _ContactsTabState extends State<_ContactsTab> {
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _initialized = true;
      sl<ContactsBloc>().add(FetchContacts());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<ContactsBloc>(),
      child: const ContactsScreen(),
    );
  }
}

class _ProfileTab extends StatefulWidget {
  const _ProfileTab();

  @override
  State<_ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<_ProfileTab> {
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _initialized = true;
      sl<ProfileBloc>().add(FetchProfile());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<ProfileBloc>(),
      child: const ProfileScreen(),
    );
  }
}
