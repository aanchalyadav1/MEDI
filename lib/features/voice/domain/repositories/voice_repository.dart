import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/voice/domain/entities/voice_command.dart';
import 'package:medipulse_ai/features/voice/domain/entities/voice_response.dart';

abstract class VoiceRepository {
  // Voice Commands
  Future<Either<ApiException, VoiceCommand>> processVoiceCommand(
    String profileId,
    String transcript,
  );

  Future<Either<ApiException, VoiceCommand>> getCommand(String commandId);

  Future<Either<ApiException, List<VoiceCommand>>> getCommands(String profileId);

  Future<Either<ApiException, void>> deleteCommand(String commandId);

  // Voice Responses
  Future<Either<ApiException, VoiceResponse>> generateResponse(
    String commandId,
    String responseText,
  );

  Future<Either<ApiException, VoiceResponse>> getResponse(String responseId);

  Future<Either<ApiException, VoiceResponse>> textToSpeech(String text);

  // Voice Settings
  Future<Either<ApiException, Map<String, dynamic>>> getVoiceSettings(
    String profileId,
  );

  Future<Either<ApiException, void>> updateVoiceSettings(
    String profileId,
    Map<String, dynamic> settings,
  );

  // Voice History
  Future<Either<ApiException, List<VoiceCommand>>> getVoiceHistory(
    String profileId, {
    DateTime? startDate,
    DateTime? endDate,
  });

  // Voice Training
  Future<Either<ApiException, void>> trainVoiceModel(String profileId);

  Future<Either<ApiException, Map<String, dynamic>>> getVoiceAccuracy(
    String profileId,
  );
}
