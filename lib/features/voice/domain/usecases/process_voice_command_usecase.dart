import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/voice/domain/entities/voice_command.dart';
import 'package:medipulse_ai/features/voice/domain/repositories/voice_repository.dart';

class ProcessVoiceCommandUseCase {

  ProcessVoiceCommandUseCase(this.repository);
  final VoiceRepository repository;

  Future<Either<ApiException, VoiceCommand>> call(
    String profileId,
    String transcript,
  ) {
    return repository.processVoiceCommand(profileId, transcript);
  }
}
