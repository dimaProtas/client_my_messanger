import 'package:equatable/equatable.dart';

abstract class ChatEvent extends Equatable {
  const ChatEvent();

  @override
  List<Object?> get props => [];
}

class FetchChats extends ChatEvent {}

class CreatePrivateChat extends ChatEvent {
  final String userId;
  const CreatePrivateChat(this.userId);

  @override
  List<Object?> get props => [userId];
}

class CreateGroupChat extends ChatEvent {
  final String name;
  final List<String> userIds;
  const CreateGroupChat(this.name, this.userIds);

  @override
  List<Object?> get props => [name, userIds];
}

class MessageReceived extends ChatEvent {
  final String chatId;
  final String content;
  const MessageReceived(this.chatId, this.content);

  @override
  List<Object?> get props => [chatId, content];
}
