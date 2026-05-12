import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/chatbot/data/datasources/chatbot_local_datasource.dart';
import 'package:medipulse_ai/features/chatbot/data/datasources/chatbot_remote_datasource.dart';
import 'package:medipulse_ai/features/chatbot/data/models/chat_message_model.dart';
import 'package:medipulse_ai/features/chatbot/data/models/chat_session_model.dart';
import 'package:medipulse_ai/features/chatbot/domain/entities/chat_message.dart';
import 'package:medipulse_ai/features/chatbot/domain/entities/chat_session.dart';
import 'package:medipulse_ai/features/chatbot/domain/repositories/chatbot_repository.dart';

class ChatbotRepositoryImpl implements ChatbotRepository {

  ChatbotRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });
  final ChatbotRemoteDataSource remoteDataSource;
  final ChatbotLocalDataSource localDataSource;

  @override
  Future<Either<ApiException, ChatSession>> createSession(
    ChatSession session,
  ) async {
    try {
      final sessionModel = ChatSessionModel.fromEntity(session);
      final createdSession = await remoteDataSource.createSession(sessionModel);
      await localDataSource.cacheSession(createdSession);
      return Right(createdSession.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, ChatSession>> getSession(String sessionId) async {
    try {
      final cachedSession = await localDataSource.getCachedSession(sessionId);
      if (cachedSession != null) {
        return Right(cachedSession.toEntity());
      }

      final session = await remoteDataSource.getSession(sessionId);
      await localDataSource.cacheSession(session);
      return Right(session.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<ChatSession>>> getSessions(String userId) async {
    try {
      final sessions = await remoteDataSource.getSessions(userId);
      await localDataSource.cacheSessions(sessions);
      return Right(sessions.map((s) => s.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, ChatSession>> updateSession(
    ChatSession session,
  ) async {
    try {
      final sessionModel = ChatSessionModel.fromEntity(session);
      final updatedSession = await remoteDataSource.updateSession(sessionModel);
      await localDataSource.cacheSession(updatedSession);
      return Right(updatedSession.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> deleteSession(String sessionId) async {
    try {
      await remoteDataSource.deleteSession(sessionId);
      await localDataSource.clearCachedSession(sessionId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, ChatSession>> archiveSession(String sessionId) async {
    try {
      final session = await remoteDataSource.archiveSession(sessionId);
      await localDataSource.cacheSession(session);
      return Right(session.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, ChatSession>> closeSession(String sessionId) async {
    try {
      final session = await remoteDataSource.closeSession(sessionId);
      await localDataSource.cacheSession(session);
      return Right(session.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, ChatMessage>> sendMessage(
    ChatMessage message,
  ) async {
    try {
      final messageModel = ChatMessageModel.fromEntity(message);
      final sentMessage = await remoteDataSource.sendMessage(messageModel);
      return Right(sentMessage.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, ChatMessage>> generateResponse(
    String sessionId,
    String userMessage,
  ) async {
    try {
      final response = await remoteDataSource.generateResponse(sessionId, userMessage);
      return Right(response.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<ChatMessage>>> getMessages(String sessionId) async {
    try {
      final messages = await remoteDataSource.getMessages(sessionId);
      return Right(messages.map((m) => m.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> markAsRead(String messageId) async {
    try {
      await remoteDataSource.markAsRead(messageId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> deleteMessage(String messageId) async {
    try {
      await remoteDataSource.deleteMessage(messageId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> updateContext(
    String sessionId,
    Map<String, dynamic> context,
  ) async {
    try {
      await remoteDataSource.updateContext(sessionId, context);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Map<String, dynamic>>> getContext(
    String sessionId,
  ) async {
    try {
      final context = await remoteDataSource.getContext(sessionId);
      return Right(context);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, ChatMessage>> getMedicineInfo(String medicineName) async {
    try {
      final response = ChatMessage(
        id: '',
        userId: 'system',
        profileId: '',
        role: 'bot',
        content: 'I can provide information about medicines. Please note that this is general information and should not replace professional medical advice. For specific questions about your medication, please consult your doctor or pharmacist.',
        timestamp: DateTime.now(),
        isRead: true,
        createdAt: DateTime.now(),
      );
      return Right(response);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, ChatMessage>> getHealthTip(String category) async {
    try {
      final response = ChatMessage(
        id: '',
        userId: 'system',
        profileId: '',
        role: 'bot',
        content: 'Here\'s a health tip for you: Stay hydrated by drinking at least 8 glasses of water daily. Proper hydration helps maintain body functions, improves energy levels, and supports overall health.',
        timestamp: DateTime.now(),
        isRead: true,
        createdAt: DateTime.now(),
      );
      return Right(response);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, ChatMessage>> getEmergencyGuidance(
    String situation,
  ) async {
    try {
      final response = ChatMessage(
        id: '',
        userId: 'system',
        profileId: '',
        role: 'bot',
        content: 'If this is a medical emergency, please call emergency services immediately (dial 911 in the US, 112 in Europe, or your local emergency number). Do not wait. For non-emergency situations, please describe your symptoms and I can provide guidance on next steps.',
        timestamp: DateTime.now(),
        isRead: true,
        createdAt: DateTime.now(),
      );
      return Right(response);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }
}
