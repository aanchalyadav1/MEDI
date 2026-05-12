import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/chatbot/data/models/chat_message_model.dart';
import 'package:medipulse_ai/features/chatbot/data/models/chat_session_model.dart';

abstract class ChatbotRemoteDataSource {
  Future<ChatSessionModel> createSession(ChatSessionModel session);
  Future<ChatSessionModel> getSession(String sessionId);
  Future<List<ChatSessionModel>> getSessions(String userId);
  Future<ChatSessionModel> updateSession(ChatSessionModel session);
  Future<void> deleteSession(String sessionId);
  Future<ChatSessionModel> archiveSession(String sessionId);
  Future<ChatSessionModel> closeSession(String sessionId);
  Future<ChatMessageModel> sendMessage(ChatMessageModel message);
  Future<ChatMessageModel> generateResponse(String sessionId, String userMessage);
  Future<List<ChatMessageModel>> getMessages(String sessionId);
  Future<void> markAsRead(String messageId);
  Future<void> deleteMessage(String messageId);
  Future<void> updateContext(String sessionId, Map<String, dynamic> context);
  Future<Map<String, dynamic>> getContext(String sessionId);
}

class ChatbotRemoteDataSourceImpl implements ChatbotRemoteDataSource {

  ChatbotRemoteDataSourceImpl(this.supabaseClient);
  final SupabaseClient supabaseClient;

  @override
  Future<ChatSessionModel> createSession(ChatSessionModel session) async {
    try {
      final response = await supabaseClient.from('chat_sessions').insert({
        'user_id': session.userId,
        'profile_id': session.profileId,
        'title': session.title,
        'status': session.status,
        'last_message_at': session.lastMessageAt.toIso8601String(),
        'message_count': session.messageCount,
        'context': session.context,
      }).select().single();

      return ChatSessionModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<ChatSessionModel> getSession(String sessionId) async {
    try {
      final response = await supabaseClient
          .from('chat_sessions')
          .select()
          .eq('id', sessionId)
          .single();

      return ChatSessionModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<ChatSessionModel>> getSessions(String userId) async {
    try {
      final response = await supabaseClient
          .from('chat_sessions')
          .select()
          .eq('user_id', userId)
          .order('last_message_at', ascending: false);

      return response
          .map((e) => ChatSessionModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<ChatSessionModel> updateSession(ChatSessionModel session) async {
    try {
      final response = await supabaseClient
          .from('chat_sessions')
          .update({
            'title': session.title,
            'status': session.status,
            'last_message_at': session.lastMessageAt.toIso8601String(),
            'message_count': session.messageCount,
            'context': session.context,
          })
          .eq('id', session.id)
          .select()
          .single();

      return ChatSessionModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> deleteSession(String sessionId) async {
    try {
      await supabaseClient.from('chat_sessions').delete().eq('id', sessionId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<ChatSessionModel> archiveSession(String sessionId) async {
    try {
      final response = await supabaseClient
          .from('chat_sessions')
          .update({'status': 'archived'})
          .eq('id', sessionId)
          .select()
          .single();

      return ChatSessionModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<ChatSessionModel> closeSession(String sessionId) async {
    try {
      final response = await supabaseClient
          .from('chat_sessions')
          .update({'status': 'closed'})
          .eq('id', sessionId)
          .select()
          .single();

      return ChatSessionModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<ChatMessageModel> sendMessage(ChatMessageModel message) async {
    try {
      final response = await supabaseClient.from('chat_messages').insert({
        'user_id': message.userId,
        'profile_id': message.profileId,
        'role': message.role,
        'content': message.content,
        'timestamp': message.timestamp.toIso8601String(),
        'message_id': message.messageId,
        'is_read': message.isRead,
        'metadata': message.metadata,
      }).select().single();

      return ChatMessageModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<ChatMessageModel> generateResponse(
    String sessionId,
    String userMessage,
  ) async {
    try {
      // Simulate AI response generation
      await Future.delayed(const Duration(seconds: 1));

      final response = await supabaseClient.from('chat_messages').insert({
        'user_id': 'system',
        'profile_id': sessionId,
        'role': 'bot',
        'content': _generateAIResponse(userMessage),
        'timestamp': DateTime.now().toIso8601String(),
        'is_read': true,
        'metadata': {'generated_by': 'ai'},
      }).select().single();

      return ChatMessageModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  String _generateAIResponse(String userMessage) {
    final lowerMessage = userMessage.toLowerCase();

    if (lowerMessage.contains('medicine') || lowerMessage.contains('drug')) {
      return 'I can help you with your medicine information. Please let me know which medicine you\'d like to know about, or I can provide general guidance on medication management.';
    } else if (lowerMessage.contains('reminder') || lowerMessage.contains('schedule')) {
      return 'I can help you set up reminders for your medicines. Would you like me to help you configure a new reminder or check your existing schedule?';
    } else if (lowerMessage.contains('health') || lowerMessage.contains('wellness')) {
      return 'Your health is important! I can provide personalized health tips, exercise recommendations, and dietary advice based on your profile. What would you like to focus on?';
    } else if (lowerMessage.contains('emergency') || lowerMessage.contains('help')) {
      return 'If this is a medical emergency, please call emergency services immediately. For non-emergency situations, I can provide guidance on what to do next.';
    } else if (lowerMessage.contains('hello') || lowerMessage.contains('hi')) {
      return 'Hello! I\'m your AI Health Companion. I\'m here to help you manage your medicines, provide health tips, and answer your health-related questions. How can I assist you today?';
    } else {
      return 'I understand you\'re asking about health-related topics. While I can provide general guidance, please remember that I\'m an AI assistant and not a replacement for professional medical advice. For specific medical concerns, please consult your healthcare provider.';
    }
  }

  @override
  Future<List<ChatMessageModel>> getMessages(String sessionId) async {
    try {
      final response = await supabaseClient
          .from('chat_messages')
          .select()
          .eq('profile_id', sessionId)
          .order('timestamp', ascending: true);

      return response
          .map((e) => ChatMessageModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> markAsRead(String messageId) async {
    try {
      await supabaseClient
          .from('chat_messages')
          .update({'is_read': true})
          .eq('id', messageId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> deleteMessage(String messageId) async {
    try {
      await supabaseClient.from('chat_messages').delete().eq('id', messageId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> updateContext(String sessionId, Map<String, dynamic> context) async {
    try {
      await supabaseClient
          .from('chat_sessions')
          .update({'context': context})
          .eq('id', sessionId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> getContext(String sessionId) async {
    try {
      final session = await getSession(sessionId);
      return session.context ?? {};
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }
}
