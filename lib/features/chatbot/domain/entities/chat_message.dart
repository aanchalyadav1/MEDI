import 'package:equatable/equatable.dart';

class ChatMessage extends Equatable {

  const ChatMessage({
    required this.id,
    required this.userId,
    required this.profileId,
    required this.role,
    required this.content,
    required this.timestamp,
    this.messageId,
    required this.isRead,
    this.metadata,
    required this.createdAt,
  });
  final String id;
  final String userId;
  final String profileId;
  final String role;
  final String content;
  final DateTime timestamp;
  final String? messageId;
  final bool isRead;
  final Map<String, dynamic>? metadata;
  final DateTime createdAt;

  @override
  List<Object?> get props => [
        id,
        userId,
        profileId,
        role,
        content,
        timestamp,
        messageId,
        isRead,
        metadata,
        createdAt,
      ];

  bool get isUser => role == 'user';
  bool get isBot => role == 'bot';
  bool get isSystem => role == 'system';
  bool get hasMetadata => metadata != null && metadata!.isNotEmpty;

  ChatMessage copyWith({
    String? id,
    String? userId,
    String? profileId,
    String? role,
    String? content,
    DateTime? timestamp,
    String? messageId,
    bool? isRead,
    Map<String, dynamic>? metadata,
    DateTime? createdAt,
  }) {
    return ChatMessage(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      profileId: profileId ?? this.profileId,
      role: role ?? this.role,
      content: content ?? this.content,
      timestamp: timestamp ?? this.timestamp,
      messageId: messageId ?? this.messageId,
      isRead: isRead ?? this.isRead,
      metadata: metadata ?? this.metadata,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
