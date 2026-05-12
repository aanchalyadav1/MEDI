import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/chatbot/domain/entities/chat_message.dart';
import 'package:medipulse_ai/features/chatbot/domain/repositories/chatbot_repository.dart';

class GenerateResponseUseCase {

  GenerateResponseUseCase(this.repository);
  final ChatbotRepository repository;

  Future<Either<ApiException, ChatMessage>> call(
    String sessionId,
    String userMessage,
  ) {
    return repository.generateResponse(sessionId, userMessage);
  }
}
