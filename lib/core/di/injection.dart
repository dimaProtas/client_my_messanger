import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../api/api_client.dart';
import '../../features/auth/data/auth_remote_data_source.dart';
import '../../features/auth/data/auth_repository_impl.dart';
import '../../features/auth/domain/auth_repository.dart';
import '../../features/auth/presentation/auth_bloc.dart';

import '../../features/contacts/data/contacts_remote_data_source.dart';
import '../../features/contacts/data/contacts_repository_impl.dart';
import '../../features/contacts/domain/contacts_repository.dart';
import '../../features/contacts/presentation/contacts_bloc.dart';

import '../../features/profile/data/profile_remote_data_source.dart';
import '../../features/profile/data/profile_repository_impl.dart';
import '../../features/profile/domain/profile_repository.dart';
import '../../features/profile/presentation/profile_bloc.dart';

import '../../features/chat/data/chat_remote_data_source.dart';
import '../../features/chat/data/chat_repository_impl.dart';
import '../../features/chat/domain/chat_repository.dart';
import '../../features/chat/presentation/chat_bloc.dart';

import '../../features/chat/data/message_remote_data_source.dart';
import '../../features/chat/data/message_repository_impl.dart';
import '../../features/chat/domain/message_repository.dart';
import '../../features/chat/presentation/chat_detail_bloc.dart';

import '../api/websocket_client.dart';

final sl = GetIt.instance; // Service Locator

Future<void> configureDependencies() async {
  // Core
  final apiClient = ApiClient();
  sl.registerLazySingleton<Dio>(() => apiClient.dio);
  sl.registerLazySingleton<FlutterSecureStorage>(() => const FlutterSecureStorage());

  // Features - Auth
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl<Dio>()),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl<AuthRemoteDataSource>(), sl<FlutterSecureStorage>()),
  );
  sl.registerLazySingleton(() => AuthBloc(sl<AuthRepository>()));

  // Features - Contacts
  sl.registerLazySingleton<ContactsRemoteDataSource>(
    () => ContactsRemoteDataSourceImpl(sl<Dio>()),
  );
  sl.registerLazySingleton<ContactsRepository>(
    () => ContactsRepositoryImpl(sl<ContactsRemoteDataSource>()),
  );
  sl.registerLazySingleton(() => ContactsBloc(sl<ContactsRepository>()));

  // Features - Profile
  sl.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(sl<Dio>()),
  );
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(sl<ProfileRemoteDataSource>()),
  );
  sl.registerLazySingleton(() => ProfileBloc(sl<ProfileRepository>()));

  // Features - Chat
  sl.registerLazySingleton<ChatRemoteDataSource>(
    () => ChatRemoteDataSourceImpl(sl<Dio>()),
  );
  sl.registerLazySingleton<ChatRepository>(
    () => ChatRepositoryImpl(sl<ChatRemoteDataSource>()),
  );
  sl.registerLazySingleton(() => ChatBloc(sl<ChatRepository>()));

  // Messaging
  sl.registerLazySingleton<WebSocketClient>(() => WebSocketClient());
  sl.registerLazySingleton<MessageRemoteDataSource>(
    () => MessageRemoteDataSourceImpl(sl<Dio>()),
  );
  sl.registerLazySingleton<MessageRepository>(
    () => MessageRepositoryImpl(sl<MessageRemoteDataSource>()),
  );

  sl.registerFactory<ChatDetailBloc>(
    () => ChatDetailBloc(sl<MessageRepository>(), sl<WebSocketClient>()),
  );
}
