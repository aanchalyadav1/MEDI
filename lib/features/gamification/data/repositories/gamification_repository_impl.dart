import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/gamification/data/datasources/gamification_local_datasource.dart';
import 'package:medipulse_ai/features/gamification/data/datasources/gamification_remote_datasource.dart';
import 'package:medipulse_ai/features/gamification/data/models/achievement_model.dart';
import 'package:medipulse_ai/features/gamification/data/models/reward_model.dart';
import 'package:medipulse_ai/features/gamification/data/models/user_points_model.dart';
import 'package:medipulse_ai/features/gamification/domain/entities/achievement.dart';
import 'package:medipulse_ai/features/gamification/domain/entities/reward.dart';
import 'package:medipulse_ai/features/gamification/domain/entities/user_points.dart';
import 'package:medipulse_ai/features/gamification/domain/repositories/gamification_repository.dart';

class GamificationRepositoryImpl implements GamificationRepository {

  GamificationRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });
  final GamificationRemoteDataSource remoteDataSource;
  final GamificationLocalDataSource localDataSource;

  @override
  Future<Either<ApiException, UserPoints>> getUserPoints(String profileId) async {
    try {
      final cachedPoints = await localDataSource.getCachedUserPoints(profileId);
      if (cachedPoints != null) {
        return Right(cachedPoints.toEntity());
      }

      final points = await remoteDataSource.getUserPoints(profileId);
      await localDataSource.cacheUserPoints(points);
      return Right(points.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, UserPoints>> addPoints(
    String profileId,
    int points,
  ) async {
    try {
      final updatedPoints = await remoteDataSource.addPoints(profileId, points);
      await localDataSource.cacheUserPoints(updatedPoints);
      return Right(updatedPoints.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, UserPoints>> redeemPoints(
    String profileId,
    int points,
  ) async {
    try {
      final updatedPoints = await remoteDataSource.redeemPoints(profileId, points);
      await localDataSource.cacheUserPoints(updatedPoints);
      return Right(updatedPoints.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, UserPoints>> checkLevelUp(String profileId) async {
    try {
      final updatedPoints = await remoteDataSource.checkLevelUp(profileId);
      await localDataSource.cacheUserPoints(updatedPoints);
      return Right(updatedPoints.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<Achievement>>> getAchievements(
    String profileId,
  ) async {
    try {
      final achievements = await remoteDataSource.getAchievements(profileId);
      return Right(achievements.map((a) => a.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Achievement>> getAchievement(
    String achievementId,
  ) async {
    try {
      final achievement = await remoteDataSource.getAchievement(achievementId);
      return Right(achievement.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Achievement>> unlockAchievement(
    String profileId,
    String achievementId,
  ) async {
    try {
      final achievement = await remoteDataSource.unlockAchievement(
        profileId,
        achievementId,
      );
      return Right(achievement.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> updateAchievementProgress(
    String profileId,
    String achievementId,
    int progress,
  ) async {
    try {
      await remoteDataSource.updateAchievementProgress(
        profileId,
        achievementId,
        progress,
      );
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<Achievement>>> getUnlockedAchievements(
    String profileId,
  ) async {
    try {
      final achievements = await remoteDataSource.getUnlockedAchievements(profileId);
      return Right(achievements.map((a) => a.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<Reward>>> getRewards() async {
    try {
      final rewards = await remoteDataSource.getRewards();
      return Right(rewards.map((r) => r.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Reward>> getReward(String rewardId) async {
    try {
      final reward = await remoteDataSource.getReward(rewardId);
      return Right(reward.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> redeemReward(
    String profileId,
    String rewardId,
  ) async {
    try {
      await remoteDataSource.redeemReward(profileId, rewardId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<Map<String, dynamic>>>> getLeaderboard({
    int? limit,
    String? category,
  }) async {
    try {
      final leaderboard = await remoteDataSource.getLeaderboard(
        limit: limit,
        category: category,
      );
      return Right(leaderboard);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, int>> getUserRank(String profileId) async {
    try {
      final rank = await remoteDataSource.getUserRank(profileId);
      return Right(rank);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, int>> getCurrentStreak(String profileId) async {
    try {
      final streak = await remoteDataSource.getCurrentStreak(profileId);
      return Right(streak);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, int>> getLongestStreak(String profileId) async {
    try {
      final streak = await remoteDataSource.getLongestStreak(profileId);
      return Right(streak);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> updateStreak(
    String profileId,
    bool completed,
  ) async {
    try {
      await remoteDataSource.updateStreak(profileId, completed);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }
}
