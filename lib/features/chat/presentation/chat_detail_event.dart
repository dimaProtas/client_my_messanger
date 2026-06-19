import 'package:equatable/equatable.dart';

abstract class ChatDetailEvent extends Equatable {
  const ChatDetailEvent();

  @override
  List<Object?> get props => [];
}

class LoadMessages extends ChatDetailEvent {
  final String chatId;
  const LoadMessages(this.chatId);

  @override
  List<Object?> get props => [chatId];
}

class SendMessage extends ChatDetailEvent {
  final String chatId;
  final String content;
  const SendMessage(this.chatId, this.content);

  @override
  List<Object?> get props => [chatId, content];
}

class NewMessageReceived extends ChatDetailEvent {
  final dynamic messageData;
  const NewMessageReceived(this.messageData);

  @override
  List<Object?> get props => [messageData];
}
