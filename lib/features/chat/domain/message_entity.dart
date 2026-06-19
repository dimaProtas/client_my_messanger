import 'package:equatable/equatable.dart';

class MessageEntity extends Equatable {
  final String id;
  final String chatId;
  final String senderId;
  final String content;
  final DateTime createdAt;
  final MessageStatus status;

  const MessageEntity({
    required this.id,
    required this.chatId,
    required this.senderId,
    required this.content,
    required this.createdAt,
    required this.status,
  });

  @override
  List<Object?> get props => [id, chatId, senderId, content, createdAt, status];
}

enum MessageStatus {
  sending,
  sent,
  delivered,
  read,
  error,
}
