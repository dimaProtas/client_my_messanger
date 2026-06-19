import 'package:equatable/equatable.dart';
import '../domain/message_entity.dart';

abstract class ChatDetailState extends Equatable {
  const ChatDetailState();

  @override
  List<Object?> get props => [];
}

class ChatDetailInitial extends ChatDetailState {}

class ChatDetailLoading extends ChatDetailState {}

class ChatDetailLoaded extends ChatDetailState {
  final List<MessageEntity> messages;
  final String chatId;
  const ChatDetailLoaded(this.messages, this.chatId);

  @override
  List<Object?> get props => [messages, chatId];
}

class ChatDetailError extends ChatDetailState {
  final String message;
  const ChatDetailError(this.message);

  @override
  List<Object?> get props => [message];
}
