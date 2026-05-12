import 'package:equatable/equatable.dart';

class VoiceCommand extends Equatable {

  const VoiceCommand({
    required this.id,
    required this.profileId,
    required this.commandType,
    required this.transcript,
    this.intent,
    this.parameters,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String profileId;
  final String commandType;
  final String transcript;
  final String? intent;
  final Map<String, dynamic>? parameters;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        profileId,
        commandType,
        transcript,
        intent,
        parameters,
        status,
        createdAt,
        updatedAt,
  ];

  bool get isMedicine => commandType == 'medicine';
  bool get isReminder => commandType == 'reminder';
  bool get isEmergency => commandType == 'emergency';
  bool get isGeneral => commandType == 'general';
  bool get isProcessing => status == 'processing';
  bool get isCompleted => status == 'completed';
  bool get isFailed => status == 'failed';
  bool get hasIntent => intent != null && intent!.isNotEmpty;
  bool get hasParameters => parameters != null && parameters!.isNotEmpty;

  VoiceCommand copyWith({
    String? id,
    String? profileId,
    String? commandType,
    String? transcript,
    String? intent,
    Map<String, dynamic>? parameters,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return VoiceCommand(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      commandType: commandType ?? this.commandType,
      transcript: transcript ?? this.transcript,
      intent: intent ?? this.intent,
      parameters: parameters ?? this.parameters,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
