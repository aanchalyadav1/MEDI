import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/voice/domain/entities/voice_response.dart';
import 'package:medipulse_ai/features/voice/domain/repositories/voice_repository.dart';

class TextToSpeechUseCase {

  TextToSpeechUseCase(this.repository);
  final VoiceRepository repository;

  Future<Either<ApiException, VoiceResponse>> call(String text) {
    return repository.textToSpeech(text);
  }
}
