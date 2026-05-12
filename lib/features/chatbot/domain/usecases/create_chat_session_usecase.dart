import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/chatbot/domain/entities/chat_session.dart';
import 'package:medipulse_ai/features/chatbot/domain/repositories/chatbot_repository.dart';

class CreateChatSessionUseCase {

  CreateChatSessionUseCase(this.repository);
  final ChatbotRepository repository;

  Future<Either<ApiException, ChatSession>> call(ChatSession session) {
    return repository.createSession(session);
  }
}
