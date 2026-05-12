import 'package:medipulse_ai/features/chatbot/domain/entities/chat_message.dart';

class ChatMessageModel extends ChatMessage {

  factory ChatMessageModel.fromEntity(ChatMessage message) {
    return ChatMessageModel(
      id: message.id,
      userId: message.userId,
      profileId: message.profileId,
      role: message.role,
      content: message.content,
      timestamp: message.timestamp,
      messageId: message.messageId,
      isRead: message.isRead,
      metadata: message.metadata,
      createdAt: message.createdAt,
    );
  }
  const ChatMessageModel({
    required super.id,
    required super.userId,
    required super.profileId,
    required super.role,
    required super.content,
    required super.timestamp,
    super.messageId,
    required super.isRead,
    super.metadata,
    required super.createdAt,
  });

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) {
    return ChatMessageModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      profileId: json['profile_id'] as String,
      role: json['role'] as String,
      content: json['content'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      messageId: json['message_id'] as String?,
      isRead: json['is_read'] as bool? ?? false,
      metadata: json['metadata'] as Map<String, dynamic>?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'profile_id': profileId,
      'role': role,
      'content': content,
      'timestamp': timestamp.toIso8601String(),
      'message_id': messageId,
      'is_read': isRead,
      'metadata': metadata,
      'created_at': createdAt.toIso8601String(),
    };
  }

  @override
  ChatMessage toEntity() {
    return ChatMessage(
      id: id,
      userId: userId,
      profileId: profileId,
      role: role,
      content: content,
      timestamp: timestamp,
      messageId: messageId,
      isRead: isRead,
      metadata: metadata,
      createdAt: createdAt,
    );
  }
}
