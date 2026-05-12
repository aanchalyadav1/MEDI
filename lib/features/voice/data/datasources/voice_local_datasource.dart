import 'package:hive_flutter/hive_flutter.dart';
import 'package:medipulse_ai/features/voice/data/models/voice_command_model.dart';

abstract class VoiceLocalDataSource {
  Future<void> cacheCommand(VoiceCommandModel command);
  Future<VoiceCommandModel?> getCachedCommand(String commandId);
  Future<void> cacheCommands(List<VoiceCommandModel> commands);
  Future<List<VoiceCommandModel>> getCachedCommands(String profileId);
  Future<void> clearCachedCommand(String commandId);
  Future<void> clearAllCachedCommands(String profileId);
}

class VoiceLocalDataSourceImpl implements VoiceLocalDataSource {

  VoiceLocalDataSourceImpl(this.hive);
  final HiveInterface hive;

  static const String _voiceBoxName = 'voice_cache';
  static const String _commandPrefix = 'voice_command_';
  static const String _profileCommandsPrefix = 'profile_voice_commands_';

  @override
  Future<void> cacheCommand(VoiceCommandModel command) async {
    try {
      final box = await hive.openBox(_voiceBoxName);
      await box.put('$_commandPrefix${command.id}', command.toJson());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<VoiceCommandModel?> getCachedCommand(String commandId) async {
    try {
      final box = await hive.openBox(_voiceBoxName);
      final commandData = box.get('$_commandPrefix$commandId');
      if (commandData == null) return null;
      return VoiceCommandModel.fromJson(commandData as Map<String, dynamic>);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> cacheCommands(List<VoiceCommandModel> commands) async {
    try {
      final box = await hive.openBox(_voiceBoxName);
      final profileId = commands.first.profileId;
      final commandIds = commands.map((c) => c.id).toList();
      await box.put('$_profileCommandsPrefix$profileId', commandIds);
      
      for (final command in commands) {
        await cacheCommand(command);
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<VoiceCommandModel>> getCachedCommands(String profileId) async {
    try {
      final box = await hive.openBox(_voiceBoxName);
      final commandIds = box.get('$_profileCommandsPrefix$profileId') as List?;
      if (commandIds == null) return [];
      
      final commands = <VoiceCommandModel>[];
      for (final commandId in commandIds) {
        final command = await getCachedCommand(commandId as String);
        if (command != null) {
          commands.add(command);
        }
      }
      return commands;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> clearCachedCommand(String commandId) async {
    try {
      final box = await hive.openBox(_voiceBoxName);
      await box.delete('$_commandPrefix$commandId');
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> clearAllCachedCommands(String profileId) async {
    try {
      final box = await hive.openBox(_voiceBoxName);
      final commandIds = box.get('$_profileCommandsPrefix$profileId') as List?;
      if (commandIds != null) {
        for (final commandId in commandIds) {
          await box.delete('$_commandPrefix$commandId');
        }
        await box.delete('$_profileCommandsPrefix$profileId');
      }
    } catch (e) {
      rethrow;
    }
  }
}
