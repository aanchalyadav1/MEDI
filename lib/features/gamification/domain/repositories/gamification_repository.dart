import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/gamification/domain/entities/achievement.dart';
import 'package:medipulse_ai/features/gamification/domain/entities/reward.dart';
import 'package:medipulse_ai/features/gamification/domain/entities/user_points.dart';

abstract class GamificationRepository {
  // User Points
  Future<Either<ApiException, UserPoints>> getUserPoints(String profileId);

  Future<Either<ApiException, UserPoints>> addPoints(
    String profileId,
    int points,
  );

  Future<Either<ApiException, UserPoints>> redeemPoints(
    String profileId,
    int points,
  );

  Future<Either<ApiException, UserPoints>> checkLevelUp(String profileId);

  // Achievements
  Future<Either<ApiException, List<Achievement>>> getAchievements(
    String profileId,
  );

  Future<Either<ApiException, Achievement>> getAchievement(
    String achievementId,
  );

  Future<Either<ApiException, Achievement>> unlockAchievement(
    String profileId,
    String achievementId,
  );

  Future<Either<ApiException, void>> updateAchievementProgress(
    String profileId,
    String achievementId,
    int progress,
  );

  Future<Either<ApiException, List<Achievement>>> getUnlockedAchievements(
    String profileId,
  );

  // Rewards
  Future<Either<ApiException, List<Reward>>> getRewards();

  Future<Either<ApiException, Reward>> getReward(String rewardId);

  Future<Either<ApiException, void>> redeemReward(
    String profileId,
    String rewardId,
  );

  // Leaderboard
  Future<Either<ApiException, List<Map<String, dynamic>>>> getLeaderboard({
    int? limit,
    String? category,
  });

  Future<Either<ApiException, int>> getUserRank(String profileId);

  // Streaks
  Future<Either<ApiException, int>> getCurrentStreak(String profileId);

  Future<Either<ApiException, int>> getLongestStreak(String profileId);

  Future<Either<ApiException, void>> updateStreak(String profileId, bool completed);
}
