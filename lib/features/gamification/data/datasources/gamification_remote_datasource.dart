import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/gamification/data/models/achievement_model.dart';
import 'package:medipulse_ai/features/gamification/data/models/reward_model.dart';
import 'package:medipulse_ai/features/gamification/data/models/user_points_model.dart';

abstract class GamificationRemoteDataSource {
  Future<UserPointsModel> getUserPoints(String profileId);
  Future<UserPointsModel> addPoints(String profileId, int points);
  Future<UserPointsModel> redeemPoints(String profileId, int points);
  Future<UserPointsModel> checkLevelUp(String profileId);
  Future<List<AchievementModel>> getAchievements(String profileId);
  Future<AchievementModel> getAchievement(String achievementId);
  Future<AchievementModel> unlockAchievement(String profileId, String achievementId);
  Future<void> updateAchievementProgress(String profileId, String achievementId, int progress);
  Future<List<AchievementModel>> getUnlockedAchievements(String profileId);
  Future<List<RewardModel>> getRewards();
  Future<RewardModel> getReward(String rewardId);
  Future<void> redeemReward(String profileId, String rewardId);
  Future<List<Map<String, dynamic>>> getLeaderboard({int? limit, String? category});
  Future<int> getUserRank(String profileId);
  Future<int> getCurrentStreak(String profileId);
  Future<int> getLongestStreak(String profileId);
  Future<void> updateStreak(String profileId, bool completed);
}

class GamificationRemoteDataSourceImpl implements GamificationRemoteDataSource {

  GamificationRemoteDataSourceImpl(this.supabaseClient);
  final SupabaseClient supabaseClient;

  @override
  Future<UserPointsModel> getUserPoints(String profileId) async {
    try {
      final response = await supabaseClient
          .from('user_points')
          .select()
          .eq('profile_id', profileId)
          .single();

      return UserPointsModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<UserPointsModel> addPoints(String profileId, int points) async {
    try {
      final current = await getUserPoints(profileId);
      final newTotal = current.totalPoints + points;
      final newAvailable = current.availablePoints + points;

      final response = await supabaseClient
          .from('user_points')
          .update({
            'total_points': newTotal,
            'available_points': newAvailable,
            'last_updated': DateTime.now().toIso8601String(),
          })
          .eq('profile_id', profileId)
          .select()
          .single();

      return UserPointsModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<UserPointsModel> redeemPoints(String profileId, int points) async {
    try {
      final current = await getUserPoints(profileId);
      if (current.availablePoints < points) {
        throw const ApiException(message: 'Insufficient points', statusCode: 400);
      }

      final newAvailable = current.availablePoints - points;
      final newRedeemed = current.redeemedPoints + points;

      final response = await supabaseClient
          .from('user_points')
          .update({
            'available_points': newAvailable,
            'redeemed_points': newRedeemed,
            'last_updated': DateTime.now().toIso8601String(),
          })
          .eq('profile_id', profileId)
          .select()
          .single();

      return UserPointsModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<UserPointsModel> checkLevelUp(String profileId) async {
    try {
      final current = await getUserPoints(profileId);
      final newLevel = (current.totalPoints / current.xpToNextLevel).floor() + 1;

      if (newLevel > current.level) {
        final response = await supabaseClient
            .from('user_points')
            .update({
              'level': newLevel,
              'last_updated': DateTime.now().toIso8601String(),
            })
            .eq('profile_id', profileId)
            .select()
            .single();

        return UserPointsModel.fromJson(response);
      }

      return current;
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<AchievementModel>> getAchievements(String profileId) async {
    try {
      final response = await supabaseClient
          .from('achievements')
          .select()
          .order('points', ascending: false);

      return response
          .map((e) => AchievementModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<AchievementModel> getAchievement(String achievementId) async {
    try {
      final response = await supabaseClient
          .from('achievements')
          .select()
          .eq('id', achievementId)
          .single();

      return AchievementModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<AchievementModel> unlockAchievement(
    String profileId,
    String achievementId,
  ) async {
    try {
      final response = await supabaseClient.from('user_achievements').insert({
        'profile_id': profileId,
        'achievement_id': achievementId,
        'unlocked_at': DateTime.now().toIso8601String(),
      }).select().single();

      final achievement = await getAchievement(achievementId);
      final unlocked = achievement.copyWith(
        isUnlocked: true,
        unlockedAt: DateTime.now(),
      );

      return AchievementModel.fromEntity(unlocked);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> updateAchievementProgress(
    String profileId,
    String achievementId,
    int progress,
  ) async {
    try {
      await supabaseClient.from('user_achievements').upsert({
        'profile_id': profileId,
        'achievement_id': achievementId,
        'progress': progress,
      });
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<AchievementModel>> getUnlockedAchievements(String profileId) async {
    try {
      final response = await supabaseClient
          .from('user_achievements')
          .select('*, achievements!inner(*)')
          .eq('profile_id', profileId)
          .eq('is_unlocked', true);

      return response
          .map((e) => AchievementModel.fromJson(e['achievements'] as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<RewardModel>> getRewards() async {
    try {
      final response = await supabaseClient
          .from('rewards')
          .select()
          .eq('is_active', true)
          .order('points_cost', ascending: true);

      return response
          .map((e) => RewardModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<RewardModel> getReward(String rewardId) async {
    try {
      final response = await supabaseClient
          .from('rewards')
          .select()
          .eq('id', rewardId)
          .single();

      return RewardModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> redeemReward(String profileId, String rewardId) async {
    try {
      await supabaseClient.from('user_rewards').insert({
        'profile_id': profileId,
        'reward_id': rewardId,
        'redeemed_at': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<Map<String, dynamic>>> getLeaderboard({int? limit, String? category}) async {
    try {
      var query = supabaseClient
          .from('user_points')
          .select('*, profiles!inner(*)')
          .order('total_points', ascending: false);

      if (limit != null) {
        query = query.limit(limit);
      }

      final response = await query;

      return response.map((e) => e as Map<String, dynamic>).toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<int> getUserRank(String profileId) async {
    try {
      final userPoints = await getUserPoints(profileId);
      final response = await supabaseClient
          .from('user_points')
          .select('total_points')
          .gte('total_points', userPoints.totalPoints)
          .order('total_points', ascending: false);

      return response.length;
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<int> getCurrentStreak(String profileId) async {
    try {
      final response = await supabaseClient
          .from('streaks')
          .select('days')
          .eq('profile_id', profileId)
          .eq('is_active', true)
          .maybeSingle();

      return response?['days'] as int? ?? 0;
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<int> getLongestStreak(String profileId) async {
    try {
      final response = await supabaseClient
          .from('streaks')
          .select('days')
          .eq('profile_id', profileId)
          .order('days', ascending: false)
          .limit(1)
          .maybeSingle();

      return response?['days'] as int? ?? 0;
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> updateStreak(String profileId, bool completed) async {
    try {
      if (completed) {
        final current = await getCurrentStreak(profileId);
        final newDays = current + 1;

        await supabaseClient.from('streaks').upsert({
          'profile_id': profileId,
          'days': newDays,
          'is_active': true,
          'last_updated': DateTime.now().toIso8601String(),
        });
      } else {
        await supabaseClient
            .from('streaks')
            .update({'is_active': false, 'end_date': DateTime.now().toIso8601String()})
            .eq('profile_id', profileId);
      }
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }
}
