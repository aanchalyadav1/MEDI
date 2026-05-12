import 'package:medipulse_ai/features/chatbot/domain/entities/chat_session.dart';

class ChatSessionModel extends ChatSession {

  factory ChatSessionModel.fromEntity(ChatSession session) {
    return ChatSessionModel(
      id: session.id,
      userId: session.userId,
      profileId: session.profileId,
      title: session.title,
      status: session.status,
      lastMessageAt: session.lastMessageAt,
      messageCount: session.messageCount,
      context: session.context,
      createdAt: session.createdAt,
      updatedAt: session.updatedAt,
    );
  }
  const ChatSessionModel({
    required super.id,
    required super.userId,
    required super.profileId,
    super.title,
    required super.status,
    required super.lastMessageAt,
    required super.messageCount,
    super.context,
    required super.createdAt,
    required super.updatedAt,
  });

  factory ChatSessionModel.fromJson(Map<String, dynamic> json) {
    return ChatSessionModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      profileId: json['profile_id'] as String,
      title: json['title'] as String?,
      status: json['status'] as String? ?? 'active',
      lastMessageAt: DateTime.parse(json['last_message_at'] as String),
      messageCount: json['message_count'] as int? ?? 0,
      context: json['context'] as Map<String, dynamic>?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'profile_id': profileId,
      'title': title,
      'status': status,
      'last_message_at': lastMessageAt.toIso8601String(),
      'message_count': messageCount,
      'context': context,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  ChatSession toEntity() {
    return ChatSession(
      id: id,
      userId: userId,
      profileId: profileId,
      title: title,
      status: status,
      lastMessageAt: lastMessageAt,
      messageCount: messageCount,
      context: context,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
