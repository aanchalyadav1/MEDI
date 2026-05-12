import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/chatbot/domain/entities/chat_message.dart';
import 'package:medipulse_ai/features/chatbot/domain/repositories/chatbot_repository.dart';

class SendMessageUseCase {

  SendMessageUseCase(this.repository);
  final ChatbotRepository repository;

  Future<Either<ApiException, ChatMessage>> call(ChatMessage message) {
    return repository.sendMessage(message);
  }
}
