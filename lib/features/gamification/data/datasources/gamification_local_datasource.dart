import 'package:hive_flutter/hive_flutter.dart';
import 'package:medipulse_ai/features/gamification/data/models/user_points_model.dart';

abstract class GamificationLocalDataSource {
  Future<void> cacheUserPoints(UserPointsModel points);
  Future<UserPointsModel?> getCachedUserPoints(String profileId);
  Future<void> clearCachedUserPoints(String profileId);
}

class GamificationLocalDataSourceImpl implements GamificationLocalDataSource {

  GamificationLocalDataSourceImpl(this.hive);
  final HiveInterface hive;

  static const String _gamificationBoxName = 'gamification_cache';
  static const String _pointsPrefix = 'user_points_';

  @override
  Future<void> cacheUserPoints(UserPointsModel points) async {
    try {
      final box = await hive.openBox(_gamificationBoxName);
      await box.put('$_pointsPrefix${points.profileId}', points.toJson());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<UserPointsModel?> getCachedUserPoints(String profileId) async {
    try {
      final box = await hive.openBox(_gamificationBoxName);
      final pointsData = box.get('$_pointsPrefix$profileId');
      if (pointsData == null) return null;
      return UserPointsModel.fromJson(pointsData as Map<String, dynamic>);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> clearCachedUserPoints(String profileId) async {
    try {
      final box = await hive.openBox(_gamificationBoxName);
      await box.delete('$_pointsPrefix$profileId');
    } catch (e) {
      rethrow;
    }
  }
}
