import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/gamification/domain/entities/user_points.dart';
import 'package:medipulse_ai/features/gamification/domain/repositories/gamification_repository.dart';

class AddPointsUseCase {

  AddPointsUseCase(this.repository);
  final GamificationRepository repository;

  Future<Either<ApiException, UserPoints>> call(String profileId, int points) {
    return repository.addPoints(profileId, points);
  }
}
