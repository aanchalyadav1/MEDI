import 'package:equatable/equatable.dart';

class ChatSession extends Equatable {

  const ChatSession({
    required this.id,
    required this.userId,
    required this.profileId,
    this.title,
    required this.status,
    required this.lastMessageAt,
    required this.messageCount,
    this.context,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String userId;
  final String profileId;
  final String? title;
  final String status;
  final DateTime lastMessageAt;
  final int messageCount;
  final Map<String, dynamic>? context;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        userId,
        profileId,
        title,
        status,
        lastMessageAt,
        messageCount,
        context,
        createdAt,
        updatedAt,
  ];

  bool get isActive => status == 'active';
  bool get isArchived => status == 'archived';
  bool get isClosed => status == 'closed';
  bool get hasContext => context != null && context!.isNotEmpty;

  ChatSession copyWith({
    String? id,
    String? userId,
    String? profileId,
    String? title,
    String? status,
    DateTime? lastMessageAt,
    int? messageCount,
    Map<String, dynamic>? context,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ChatSession(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      profileId: profileId ?? this.profileId,
      title: title ?? this.title,
      status: status ?? this.status,
      lastMessageAt: lastMessageAt ?? this.lastMessageAt,
      messageCount: messageCount ?? this.messageCount,
      context: context ?? this.context,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
