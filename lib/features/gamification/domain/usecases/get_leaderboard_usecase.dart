import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/gamification/domain/repositories/gamification_repository.dart';

class GetLeaderboardUseCase {

  GetLeaderboardUseCase(this.repository);
  final GamificationRepository repository;

  Future<Either<ApiException, List<Map<String, dynamic>>>> call({
    int? limit,
    String? category,
  }) {
    return repository.getLeaderboard(limit: limit, category: category);
  }
}
