import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:async';
import '../domain/message_repository.dart';
import '../../../core/api/websocket_client.dart';
import 'chat_detail_event.dart';
import 'chat_detail_state.dart';
import '../domain/message_entity.dart';

class ChatDetailBloc extends Bloc<ChatDetailEvent, ChatDetailState> {
  final MessageRepository _messageRepository;
  final WebSocketClient _webSocketClient;
  StreamSubscription? _wsSubscription;

  ChatDetailBloc(this._messageRepository, this._webSocketClient) : super(ChatDetailInitial()) {
    on<LoadMessages>(_onLoadMessages);
    on<SendMessage>(_onSendMessage);
    on<NewMessageReceived>(_onNewMessageReceived);

    _wsSubscription = _webSocketClient.messages.listen((data) {
      if (data is Map<String, dynamic> && data['type'] == 'new_message') {
        add(NewMessageReceived(data));
      }
    });
  }

  Future<void> _onLoadMessages(LoadMessages event, Emitter<ChatDetailState> emit) async {
    if (state is ChatDetailLoading) return;

    final currentState = state;
    String? cursor;
    
    if (currentState is ChatDetailLoaded) {
      if (currentState.messages.isNotEmpty) {
        cursor = currentState.messages.first.createdAt.toIso8601String();
      }
    }

    if (cursor == null) {
      emit(ChatDetailLoading());
    }

    final result = await _messageRepository.getMessages(
      event.chatId, 
      cursor: cursor, 
      limit: 20,
    );
    
    result.fold(
      (failure) => emit(ChatDetailError(failure.message)),
      (messages) {
        if (cursor == null) {
          emit(ChatDetailLoaded(messages, event.chatId));
        } else {
          if (currentState is ChatDetailLoaded) {
            // Prepend new messages to the top of the list
            emit(ChatDetailLoaded([...messages, ...currentState.messages], event.chatId));
          } else {
            emit(ChatDetailLoaded(messages, event.chatId));
          }
        }
      },
    );
  }

  Future<void> _onSendMessage(SendMessage event, Emitter<ChatDetailState> emit) async {
    final currentState = state;
    List<MessageEntity> currentMessages = [];
    if (currentState is ChatDetailLoaded) {
      currentMessages = currentState.messages;
    }

    final optimisticMessage = MessageEntity(
      id: 'temp_${DateTime.now().millisecondsSinceEpoch}',
      chatId: event.chatId,
      senderId: 'me',
      content: event.content,
      createdAt: DateTime.now(),
      status: MessageStatus.sending,
    );

    emit(ChatDetailLoaded([...currentMessages, optimisticMessage], event.chatId));

    final result = await _messageRepository.sendMessage(event.chatId, event.content);
    result.fold(
      (failure) {
        final s = state;
        if (s is ChatDetailLoaded) {
          final filtered = s.messages
              .where((m) => m.id != optimisticMessage.id)
              .toList();
          emit(ChatDetailLoaded(filtered, event.chatId));
        }
      },
      (sentMessage) {
        final s = state;
        if (s is ChatDetailLoaded) {
          final updatedMessages = s.messages.map((m) =>
            m.id == optimisticMessage.id ? sentMessage : m
          ).toList();
          emit(ChatDetailLoaded(updatedMessages, event.chatId));
        }
      },
    );
  }

  void _onNewMessageReceived(NewMessageReceived event, Emitter<ChatDetailState> emit) {
    if (state is ChatDetailLoaded) {
      final currentState = state as ChatDetailLoaded;

      final data = event.messageData as Map<String, dynamic>;
      final dataType = data['type'] as String?;
      if (dataType != 'new_message') return;

      final messagePayload = data['message'] as Map<String, dynamic>?;
      if (messagePayload == null) return;

      final newMessage = MessageEntity(
        id: messagePayload['id'] as String? ?? '',
        chatId: messagePayload['chat_id'] as String? ?? '',
        senderId: messagePayload['sender_id'] as String? ?? '',
        content: messagePayload['content'] as String? ?? '',
        createdAt: _parseDateTime(messagePayload['sent_at']),
        status: MessageStatus.delivered,
      );

      if (newMessage.chatId == currentState.chatId &&
          !currentState.messages.any((m) => m.id == newMessage.id)) {
        emit(ChatDetailLoaded([...currentState.messages, newMessage], currentState.chatId));
      }
    }
  }

  DateTime _parseDateTime(dynamic value) {
    if (value is String && value.isNotEmpty) {
      return DateTime.tryParse(value) ?? DateTime.now();
    }
    return DateTime.now();
  }

  @override
  Future<void> close() {
    _wsSubscription?.cancel();
    return super.close();
  }
}

