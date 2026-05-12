import 'package:equatable/equatable.dart';

class VoiceResponse extends Equatable {

  const VoiceResponse({
    required this.id,
    required this.commandId,
    required this.responseText,
    this.audioUrl,
    required this.responseType,
    this.data,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String commandId;
  final String responseText;
  final String? audioUrl;
  final String responseType;
  final Map<String, dynamic>? data;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        commandId,
        responseText,
        audioUrl,
        responseType,
        data,
        createdAt,
        updatedAt,
  ];

  bool get isSuccess => responseType == 'success';
  bool get isError => responseType == 'error';
  bool get isInfo => responseType == 'info';
  bool get hasAudio => audioUrl != null && audioUrl!.isNotEmpty;
  bool get hasData => data != null && data!.isNotEmpty;

  VoiceResponse copyWith({
    String? id,
    String? commandId,
    String? responseText,
    String? audioUrl,
    String? responseType,
    Map<String, dynamic>? data,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return VoiceResponse(
      id: id ?? this.id,
      commandId: commandId ?? this.commandId,
      responseText: responseText ?? this.responseText,
      audioUrl: audioUrl ?? this.audioUrl,
      responseType: responseType ?? this.responseType,
      data: data ?? this.data,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
