import 'package:equatable/equatable.dart';

class ChatEntity extends Equatable {
  final String id;
  final String name; // For group chats, or the other user's name for private chats
  final String lastMessage;
  final DateTime lastMessageDate;
  final int unreadCount;
  final bool isGroup;
  final List<String> participants;

  const ChatEntity({
    required this.id,
    required this.name,
    required this.lastMessage,
    required this.lastMessageDate,
    required this.unreadCount,
    required this.isGroup,
    required this.participants,
  });

  @override
  List<Object?> get props => [id, name, lastMessage, lastMessageDate, unreadCount, isGroup, participants];
}
