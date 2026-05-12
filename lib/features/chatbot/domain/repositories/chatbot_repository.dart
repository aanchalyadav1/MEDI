import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/chatbot/domain/entities/chat_message.dart';
import 'package:medipulse_ai/features/chatbot/domain/entities/chat_session.dart';

abstract class ChatbotRepository {
  // Chat Sessions
  Future<Either<ApiException, ChatSession>> createSession(ChatSession session);

  Future<Either<ApiException, ChatSession>> getSession(String sessionId);

  Future<Either<ApiException, List<ChatSession>>> getSessions(String userId);

  Future<Either<ApiException, ChatSession>> updateSession(ChatSession session);

  Future<Either<ApiException, void>> deleteSession(String sessionId);

  Future<Either<ApiException, ChatSession>> archiveSession(String sessionId);

  Future<Either<ApiException, ChatSession>> closeSession(String sessionId);

  // Chat Messages
  Future<Either<ApiException, ChatMessage>> sendMessage(ChatMessage message);

  Future<Either<ApiException, ChatMessage>> generateResponse(
    String sessionId,
    String userMessage,
  );

  Future<Either<ApiException, List<ChatMessage>>> getMessages(String sessionId);

  Future<Either<ApiException, void>> markAsRead(String messageId);

  Future<Either<ApiException, void>> deleteMessage(String messageId);

  // AI Context
  Future<Either<ApiException, void>> updateContext(
    String sessionId,
    Map<String, dynamic> context,
  );

  Future<Either<ApiException, Map<String, dynamic>>> getContext(String sessionId);

  // Quick Actions
  Future<Either<ApiException, ChatMessage>> getMedicineInfo(String medicineName);

  Future<Either<ApiException, ChatMessage>> getHealthTip(String category);

  Future<Either<ApiException, ChatMessage>> getEmergencyGuidance(
    String situation,
  );
}
