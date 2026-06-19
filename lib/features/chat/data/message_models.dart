class MessageModel {
  final String id;
  final String chatId;
  final String senderId;
  final String content;
  final String sentAt;
  final String status;
  final String? updatedAt;

  const MessageModel({
    required this.id,
    required this.chatId,
    required this.senderId,
    required this.content,
    required this.sentAt,
    required this.status,
    this.updatedAt,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      id: json['id'] as String,
      chatId: json['chat_id'] as String,
      senderId: json['sender_id'] as String,
      content: json['content'] as String,
      sentAt: json['sent_at'] as String,
      status: json['status'] as String,
      updatedAt: json['updated_at'] as String?,
    );
  }
}
