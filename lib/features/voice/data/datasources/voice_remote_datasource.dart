import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/voice/data/models/voice_command_model.dart';
import 'package:medipulse_ai/features/voice/data/models/voice_response_model.dart';

abstract class VoiceRemoteDataSource {
  Future<VoiceCommandModel> processVoiceCommand(String profileId, String transcript);
  Future<VoiceCommandModel> getCommand(String commandId);
  Future<List<VoiceCommandModel>> getCommands(String profileId);
  Future<void> deleteCommand(String commandId);
  Future<VoiceResponseModel> generateResponse(String commandId, String responseText);
  Future<VoiceResponseModel> getResponse(String responseId);
  Future<VoiceResponseModel> textToSpeech(String text);
  Future<Map<String, dynamic>> getVoiceSettings(String profileId);
  Future<void> updateVoiceSettings(String profileId, Map<String, dynamic> settings);
  Future<List<VoiceCommandModel>> getVoiceHistory(String profileId,
      {DateTime? startDate, DateTime? endDate});
  Future<void> trainVoiceModel(String profileId);
  Future<Map<String, dynamic>> getVoiceAccuracy(String profileId);
}

class VoiceRemoteDataSourceImpl implements VoiceRemoteDataSource {

  VoiceRemoteDataSourceImpl(this.supabaseClient);
  final SupabaseClient supabaseClient;

  @override
  Future<VoiceCommandModel> processVoiceCommand(
    String profileId,
    String transcript,
  ) async {
    try {
      final intent = _extractIntent(transcript);
      final parameters = _extractParameters(transcript, intent);
      final commandType = _determineCommandType(intent);

      final response = await supabaseClient.from('voice_commands').insert({
        'profile_id': profileId,
        'command_type': commandType,
        'transcript': transcript,
        'intent': intent,
        'parameters': parameters,
        'status': 'completed',
      }).select().single();

      return VoiceCommandModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  String _extractIntent(String transcript) {
    final lower = transcript.toLowerCase();
    if (lower.contains('medicine') || lower.contains('medication')) {
      return 'manage_medicine';
    } else if (lower.contains('reminder') || lower.contains('schedule')) {
      return 'set_reminder';
    } else if (lower.contains('emergency') || lower.contains('help')) {
      return 'emergency';
    } else if (lower.contains('health') || lower.contains('how are you')) {
      return 'health_status';
    } else {
      return 'general_query';
    }
  }

  Map<String, dynamic> _extractParameters(String transcript, String intent) {
    final params = <String, dynamic>{};
    final lower = transcript.toLowerCase();

    if (intent == 'manage_medicine') {
      if (lower.contains('take')) {
        params['action'] = 'take';
      } else if (lower.contains('skip')) {
        params['action'] = 'skip';
      }
    } else if (intent == 'set_reminder') {
      if (lower.contains('tomorrow')) {
        params['time'] = 'tomorrow';
      } else if (lower.contains('today')) {
        params['time'] = 'today';
      }
    }

    return params;
  }

  String _determineCommandType(String intent) {
    switch (intent) {
      case 'manage_medicine':
        return 'medicine';
      case 'set_reminder':
        return 'reminder';
      case 'emergency':
        return 'emergency';
      default:
        return 'general';
    }
  }

  @override
  Future<VoiceCommandModel> getCommand(String commandId) async {
    try {
      final response = await supabaseClient
          .from('voice_commands')
          .select()
          .eq('id', commandId)
          .single();

      return VoiceCommandModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<VoiceCommandModel>> getCommands(String profileId) async {
    try {
      final response = await supabaseClient
          .from('voice_commands')
          .select()
          .eq('profile_id', profileId)
          .order('created_at', ascending: false);

      return response
          .map((e) => VoiceCommandModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> deleteCommand(String commandId) async {
    try {
      await supabaseClient.from('voice_commands').delete().eq('id', commandId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<VoiceResponseModel> generateResponse(
    String commandId,
    String responseText,
  ) async {
    try {
      final response = await supabaseClient.from('voice_responses').insert({
        'command_id': commandId,
        'response_text': responseText,
        'response_type': 'success',
      }).select().single();

      return VoiceResponseModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<VoiceResponseModel> getResponse(String responseId) async {
    try {
      final response = await supabaseClient
          .from('voice_responses')
          .select()
          .eq('id', responseId)
          .single();

      return VoiceResponseModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<VoiceResponseModel> textToSpeech(String text) async {
    try {
      // Simulated TTS - in real implementation, use a TTS service
      await Future.delayed(const Duration(milliseconds: 500));

      return VoiceResponseModel(
        id: '',
        commandId: '',
        responseText: text,
        audioUrl: 'https://example.com/audio/${DateTime.now().millisecondsSinceEpoch}.mp3',
        responseType: 'success',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> getVoiceSettings(String profileId) async {
    try {
      final response = await supabaseClient
          .from('voice_settings')
          .select()
          .eq('profile_id', profileId)
          .maybeSingle();

      return response as Map<String, dynamic>? ?? {
        'language': 'en-US',
        'voice_speed': 1.0,
        'voice_pitch': 1.0,
        'auto_response': true,
      };
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> updateVoiceSettings(
    String profileId,
    Map<String, dynamic> settings,
  ) async {
    try {
      await supabaseClient.from('voice_settings').upsert({
        'profile_id': profileId,
        ...settings,
      });
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<VoiceCommandModel>> getVoiceHistory(String profileId,
      {DateTime? startDate, DateTime? endDate}) async {
    try {
      var query = supabaseClient
          .from('voice_commands')
          .select()
          .eq('profile_id', profileId);

      if (startDate != null) {
        query = query.gte('created_at', startDate.toIso8601String());
      }
      if (endDate != null) {
        query = query.lte('created_at', endDate.toIso8601String());
      }

      final response = await query.order('created_at', ascending: false);

      return response
          .map((e) => VoiceCommandModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> trainVoiceModel(String profileId) async {
    try {
      // Simulated training - in real implementation, use ML service
      await Future.delayed(const Duration(seconds: 2));
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> getVoiceAccuracy(String profileId) async {
    try {
      // Simulated accuracy metrics
      return {
        'accuracy': 0.92,
        'total_commands': 150,
        'successful_commands': 138,
        'last_trained': DateTime.now().toIso8601String(),
      };
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }
}
