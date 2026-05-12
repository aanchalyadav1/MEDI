import 'package:equatable/equatable.dart';

class CaregiverRequest extends Equatable {

  const CaregiverRequest({
    required this.id,
    required this.requesterUserId,
    required this.requesterProfileId,
    required this.targetUserId,
    required this.targetProfileId,
    required this.relationship,
    required this.permissionLevel,
    required this.status,
    this.message,
    required this.createdAt,
    this.respondedAt,
    this.responseMessage,
  });
  final String id;
  final String requesterUserId;
  final String requesterProfileId;
  final String targetUserId;
  final String targetProfileId;
  final String relationship;
  final String permissionLevel;
  final String status;
  final String? message;
  final DateTime createdAt;
  final DateTime? respondedAt;
  final String? responseMessage;

  @override
  List<Object?> get props => [
        id,
        requesterUserId,
        requesterProfileId,
        targetUserId,
        targetProfileId,
        relationship,
        permissionLevel,
        status,
        message,
        createdAt,
        respondedAt,
        responseMessage,
      ];

  bool get isPending => status == 'pending';
  bool get isAccepted => status == 'accepted';
  bool get isRejected => status == 'rejected';
  bool get isCancelled => status == 'cancelled';
  bool get isExpired => status == 'expired';

  CaregiverRequest copyWith({
    String? id,
    String? requesterUserId,
    String? requesterProfileId,
    String? targetUserId,
    String? targetProfileId,
    String? relationship,
    String? permissionLevel,
    String? status,
    String? message,
    DateTime? createdAt,
    DateTime? respondedAt,
    String? responseMessage,
  }) {
    return CaregiverRequest(
      id: id ?? this.id,
      requesterUserId: requesterUserId ?? this.requesterUserId,
      requesterProfileId: requesterProfileId ?? this.requesterProfileId,
      targetUserId: targetUserId ?? this.targetUserId,
      targetProfileId: targetProfileId ?? this.targetProfileId,
      relationship: relationship ?? this.relationship,
      permissionLevel: permissionLevel ?? this.permissionLevel,
      status: status ?? this.status,
      message: message ?? this.message,
      createdAt: createdAt ?? this.createdAt,
      respondedAt: respondedAt ?? this.respondedAt,
      responseMessage: responseMessage ?? this.responseMessage,
    );
  }
}
