class ChatModel {
  final String id;
  final String type;
  final String name;
  final String? createdBy;
  final List<ChatMemberModel> members;
  final LastMessageModel? lastMessage;
  final String createdAt;
  final String updatedAt;

  const ChatModel({
    required this.id,
    required this.type,
    required this.name,
    this.createdBy,
    this.members = const [],
    this.lastMessage,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ChatModel.fromJson(Map<String, dynamic> json) {
    return ChatModel(
      id: json['id'] as String? ?? '',
      type: json['type'] as String? ?? '',
      name: json['name'] as String? ?? '',
      createdBy: json['created_by'] as String?,
      members: (json['members'] as List<dynamic>?)
              ?.map((e) => ChatMemberModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      lastMessage: json['last_message'] != null && (json['last_message'] is Map)
          ? LastMessageModel.fromJson(json['last_message'] as Map<String, dynamic>)
          : null,
      createdAt: json['created_at'] as String? ?? '',
      updatedAt: json['updated_at'] as String? ?? '',
    );
  }
}

class ChatMemberModel {
  final String id;
  final String username;
  final String joinedAt;

  const ChatMemberModel({
    required this.id,
    required this.username,
    required this.joinedAt,
  });

  factory ChatMemberModel.fromJson(Map<String, dynamic> json) {
    return ChatMemberModel(
      id: json['id'] as String? ?? '',
      username: json['username'] as String? ?? '',
      joinedAt: json['joined_at'] as String? ?? '',
    );
  }
}

class LastMessageModel {
  final String content;
  final String sentAt;
  final String senderId;

  const LastMessageModel({
    required this.content,
    required this.sentAt,
    required this.senderId,
  });

  factory LastMessageModel.fromJson(Map<String, dynamic> json) {
    return LastMessageModel(
      content: json['content'] as String? ?? '',
      sentAt: json['sent_at'] as String? ?? '',
      senderId: json['sender_id'] as String? ?? '',
    );
  }
}
