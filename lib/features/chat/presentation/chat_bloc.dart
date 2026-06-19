import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/chat_repository.dart';
import 'chat_event.dart';
import 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final ChatRepository _repository;

  ChatBloc(this._repository) : super(ChatInitial()) {
    on<FetchChats>(_onFetchChats);
    on<CreatePrivateChat>(_onCreatePrivateChat);
    on<CreateGroupChat>(_onCreateGroupChat);
    on<MessageReceived>(_onMessageReceived);
  }

  Future<void> _onFetchChats(FetchChats event, Emitter<ChatState> emit) async {
    emit(ChatLoading());
    final result = await _repository.getChats();
    result.fold(
      (failure) => emit(const ChatError('Failed to fetch chats')),
      (chats) => emit(ChatLoaded(chats)),
    );
  }

  Future<void> _onCreatePrivateChat(CreatePrivateChat event, Emitter<ChatState> emit) async {
    final result = await _repository.createPrivateChat(event.userId);
    result.fold(
      (failure) => emit(const ChatError('Failed to create private chat')),
      (_) => add(FetchChats()),
    );
  }

  Future<void> _onCreateGroupChat(CreateGroupChat event, Emitter<ChatState> emit) async {
    final result = await _repository.createGroupChat(event.name, event.userIds);
    result.fold(
      (failure) => emit(const ChatError('Failed to create group chat')),
      (_) => add(FetchChats()),
    );
  }

  void _onMessageReceived(MessageReceived event, Emitter<ChatState> emit) {
    add(FetchChats());
  }
}
