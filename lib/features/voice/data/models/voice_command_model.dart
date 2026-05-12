import 'package:medipulse_ai/features/voice/domain/entities/voice_command.dart';

class VoiceCommandModel extends VoiceCommand {

  factory VoiceCommandModel.fromEntity(VoiceCommand command) {
    return VoiceCommandModel(
      id: command.id,
      profileId: command.profileId,
      commandType: command.commandType,
      transcript: command.transcript,
      intent: command.intent,
      parameters: command.parameters,
      status: command.status,
      createdAt: command.createdAt,
      updatedAt: command.updatedAt,
    );
  }
  const VoiceCommandModel({
    required super.id,
    required super.profileId,
    required super.commandType,
    required super.transcript,
    super.intent,
    super.parameters,
    required super.status,
    required super.createdAt,
    required super.updatedAt,
  });

  factory VoiceCommandModel.fromJson(Map<String, dynamic> json) {
    return VoiceCommandModel(
      id: json['id'] as String,
      profileId: json['profile_id'] as String,
      commandType: json['command_type'] as String,
      transcript: json['transcript'] as String,
      intent: json['intent'] as String?,
      parameters: json['parameters'] as Map<String, dynamic>?,
      status: json['status'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'profile_id': profileId,
      'command_type': commandType,
      'transcript': transcript,
      'intent': intent,
      'parameters': parameters,
      'status': status,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  VoiceCommand toEntity() {
    return VoiceCommand(
      id: id,
      profileId: profileId,
      commandType: commandType,
      transcript: transcript,
      intent: intent,
      parameters: parameters,
      status: status,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
