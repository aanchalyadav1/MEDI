import 'package:hive_flutter/hive_flutter.dart';
import 'package:medipulse_ai/features/chatbot/data/models/chat_message_model.dart';
import 'package:medipulse_ai/features/chatbot/data/models/chat_session_model.dart';

abstract class ChatbotLocalDataSource {
  Future<void> cacheSession(ChatSessionModel session);
  Future<ChatSessionModel?> getCachedSession(String sessionId);
  Future<void> cacheSessions(List<ChatSessionModel> sessions);
  Future<List<ChatSessionModel>> getCachedSessions(String userId);
  Future<void> clearCachedSession(String sessionId);
  Future<void> clearAllCachedSessions();
}

class ChatbotLocalDataSourceImpl implements ChatbotLocalDataSource {

  ChatbotLocalDataSourceImpl(this.hive);
  final HiveInterface hive;

  static const String _chatBoxName = 'chatbot_cache';
  static const String _sessionPrefix = 'chat_session_';
  static const String _userSessionsPrefix = 'user_chat_sessions_';

  @override
  Future<void> cacheSession(ChatSessionModel session) async {
    try {
      final box = await hive.openBox(_chatBoxName);
      await box.put('$_sessionPrefix${session.id}', session.toJson());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ChatSessionModel?> getCachedSession(String sessionId) async {
    try {
      final box = await hive.openBox(_chatBoxName);
      final sessionData = box.get('$_sessionPrefix$sessionId');
      if (sessionData == null) return null;
      return ChatSessionModel.fromJson(sessionData as Map<String, dynamic>);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> cacheSessions(List<ChatSessionModel> sessions) async {
    try {
      final box = await hive.openBox(_chatBoxName);
      final userId = sessions.first.userId;
      final sessionIds = sessions.map((s) => s.id).toList();
      await box.put('$_userSessionsPrefix$userId', sessionIds);
      
      for (final session in sessions) {
        await cacheSession(session);
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<ChatSessionModel>> getCachedSessions(String userId) async {
    try {
      final box = await hive.openBox(_chatBoxName);
      final sessionIds = box.get('$_userSessionsPrefix$userId') as List?;
      if (sessionIds == null) return [];
      
      final sessions = <ChatSessionModel>[];
      for (final sessionId in sessionIds) {
        final session = await getCachedSession(sessionId as String);
        if (session != null) {
          sessions.add(session);
        }
      }
      return sessions;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> clearCachedSession(String sessionId) async {
    try {
      final box = await hive.openBox(_chatBoxName);
      await box.delete('$_sessionPrefix$sessionId');
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> clearAllCachedSessions() async {
    try {
      final box = await hive.openBox(_chatBoxName);
      await box.clear();
    } catch (e) {
      rethrow;
    }
  }
}
