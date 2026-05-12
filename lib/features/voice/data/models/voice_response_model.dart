import 'package:medipulse_ai/features/voice/domain/entities/voice_response.dart';

class VoiceResponseModel extends VoiceResponse {

  factory VoiceResponseModel.fromEntity(VoiceResponse response) {
    return VoiceResponseModel(
      id: response.id,
      commandId: response.commandId,
      responseText: response.responseText,
      audioUrl: response.audioUrl,
      responseType: response.responseType,
      data: response.data,
      createdAt: response.createdAt,
      updatedAt: response.updatedAt,
    );
  }
  const VoiceResponseModel({
    required super.id,
    required super.commandId,
    required super.responseText,
    super.audioUrl,
    required super.responseType,
    super.data,
    required super.createdAt,
    required super.updatedAt,
  });

  factory VoiceResponseModel.fromJson(Map<String, dynamic> json) {
    return VoiceResponseModel(
      id: json['id'] as String,
      commandId: json['command_id'] as String,
      responseText: json['response_text'] as String,
      audioUrl: json['audio_url'] as String?,
      responseType: json['response_type'] as String,
      data: json['data'] as Map<String, dynamic>?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'command_id': commandId,
      'response_text': responseText,
      'audio_url': audioUrl,
      'response_type': responseType,
      'data': data,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  VoiceResponse toEntity() {
    return VoiceResponse(
      id: id,
      commandId: commandId,
      responseText: responseText,
      audioUrl: audioUrl,
      responseType: responseType,
      data: data,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
