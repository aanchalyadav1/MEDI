import 'package:medipulse_ai/features/caregiver/domain/entities/caregiver_request.dart';

class CaregiverRequestModel extends CaregiverRequest {

  factory CaregiverRequestModel.fromEntity(CaregiverRequest request) {
    return CaregiverRequestModel(
      id: request.id,
      requesterUserId: request.requesterUserId,
      requesterProfileId: request.requesterProfileId,
      targetUserId: request.targetUserId,
      targetProfileId: request.targetProfileId,
      relationship: request.relationship,
      permissionLevel: request.permissionLevel,
      status: request.status,
      message: request.message,
      createdAt: request.createdAt,
      respondedAt: request.respondedAt,
      responseMessage: request.responseMessage,
    );
  }
  const CaregiverRequestModel({
    required super.id,
    required super.requesterUserId,
    required super.requesterProfileId,
    required super.targetUserId,
    required super.targetProfileId,
    required super.relationship,
    required super.permissionLevel,
    required super.status,
    super.message,
    required super.createdAt,
    super.respondedAt,
    super.responseMessage,
  });

  factory CaregiverRequestModel.fromJson(Map<String, dynamic> json) {
    return CaregiverRequestModel(
      id: json['id'] as String,
      requesterUserId: json['requester_user_id'] as String,
      requesterProfileId: json['requester_profile_id'] as String,
      targetUserId: json['target_user_id'] as String,
      targetProfileId: json['target_profile_id'] as String,
      relationship: json['relationship'] as String,
      permissionLevel: json['permission_level'] as String,
      status: json['status'] as String? ?? 'pending',
      message: json['message'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      respondedAt: json['responded_at'] != null
          ? DateTime.parse(json['responded_at'] as String)
          : null,
      responseMessage: json['response_message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'requester_user_id': requesterUserId,
      'requester_profile_id': requesterProfileId,
      'target_user_id': targetUserId,
      'target_profile_id': targetProfileId,
      'relationship': relationship,
      'permission_level': permissionLevel,
      'status': status,
      'message': message,
      'created_at': createdAt.toIso8601String(),
      'responded_at': respondedAt?.toIso8601String(),
      'response_message': responseMessage,
    };
  }

  @override
  CaregiverRequest toEntity() {
    return CaregiverRequest(
      id: id,
      requesterUserId: requesterUserId,
      requesterProfileId: requesterProfileId,
      targetUserId: targetUserId,
      targetProfileId: targetProfileId,
      relationship: relationship,
      permissionLevel: permissionLevel,
      status: status,
      message: message,
      createdAt: createdAt,
      respondedAt: respondedAt,
      responseMessage: responseMessage,
    );
  }
}
