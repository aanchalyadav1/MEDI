import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/gamification/domain/entities/achievement.dart';
import 'package:medipulse_ai/features/gamification/domain/repositories/gamification_repository.dart';

class UnlockAchievementUseCase {

  UnlockAchievementUseCase(this.repository);
  final GamificationRepository repository;

  Future<Either<ApiException, Achievement>> call(
    String profileId,
    String achievementId,
  ) {
    return repository.unlockAchievement(profileId, achievementId);
  }
}
