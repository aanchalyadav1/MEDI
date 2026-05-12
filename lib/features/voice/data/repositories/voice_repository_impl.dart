import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/voice/data/datasources/voice_local_datasource.dart';
import 'package:medipulse_ai/features/voice/data/datasources/voice_remote_datasource.dart';
import 'package:medipulse_ai/features/voice/data/models/voice_command_model.dart';
import 'package:medipulse_ai/features/voice/data/models/voice_response_model.dart';
import 'package:medipulse_ai/features/voice/domain/entities/voice_command.dart';
import 'package:medipulse_ai/features/voice/domain/entities/voice_response.dart';
import 'package:medipulse_ai/features/voice/domain/repositories/voice_repository.dart';

class VoiceRepositoryImpl implements VoiceRepository {

  VoiceRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });
  final VoiceRemoteDataSource remoteDataSource;
  final VoiceLocalDataSource localDataSource;

  @override
  Future<Either<ApiException, VoiceCommand>> processVoiceCommand(
    String profileId,
    String transcript,
  ) async {
    try {
      final command = await remoteDataSource.processVoiceCommand(profileId, transcript);
      await localDataSource.cacheCommand(command);
      return Right(command.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, VoiceCommand>> getCommand(String commandId) async {
    try {
      final cachedCommand = await localDataSource.getCachedCommand(commandId);
      if (cachedCommand != null) {
        return Right(cachedCommand.toEntity());
      }

      final command = await remoteDataSource.getCommand(commandId);
      await localDataSource.cacheCommand(command);
      return Right(command.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<VoiceCommand>>> getCommands(
    String profileId,
  ) async {
    try {
      final commands = await remoteDataSource.getCommands(profileId);
      await localDataSource.cacheCommands(commands);
      return Right(commands.map((c) => c.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> deleteCommand(String commandId) async {
    try {
      await remoteDataSource.deleteCommand(commandId);
      await localDataSource.clearCachedCommand(commandId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, VoiceResponse>> generateResponse(
    String commandId,
    String responseText,
  ) async {
    try {
      final response = await remoteDataSource.generateResponse(commandId, responseText);
      return Right(response.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, VoiceResponse>> getResponse(String responseId) async {
    try {
      final response = await remoteDataSource.getResponse(responseId);
      return Right(response.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, VoiceResponse>> textToSpeech(String text) async {
    try {
      final response = await remoteDataSource.textToSpeech(text);
      return Right(response.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Map<String, dynamic>>> getVoiceSettings(
    String profileId,
  ) async {
    try {
      final settings = await remoteDataSource.getVoiceSettings(profileId);
      return Right(settings);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> updateVoiceSettings(
    String profileId,
    Map<String, dynamic> settings,
  ) async {
    try {
      await remoteDataSource.updateVoiceSettings(profileId, settings);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<VoiceCommand>>> getVoiceHistory(
    String profileId, {
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      final commands = await remoteDataSource.getVoiceHistory(profileId,
          startDate: startDate, endDate: endDate);
      return Right(commands.map((c) => c.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> trainVoiceModel(String profileId) async {
    try {
      await remoteDataSource.trainVoiceModel(profileId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Map<String, dynamic>>> getVoiceAccuracy(
    String profileId,
  ) async {
    try {
      final accuracy = await remoteDataSource.getVoiceAccuracy(profileId);
      return Right(accuracy);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }
}
