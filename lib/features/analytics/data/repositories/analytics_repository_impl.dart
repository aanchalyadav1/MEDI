import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/analytics/data/datasources/analytics_local_datasource.dart';
import 'package:medipulse_ai/features/analytics/data/datasources/analytics_remote_datasource.dart';
import 'package:medipulse_ai/features/analytics/data/models/analytics_report_model.dart';
import 'package:medipulse_ai/features/analytics/data/models/health_metric_model.dart';
import 'package:medipulse_ai/features/analytics/domain/entities/analytics_report.dart';
import 'package:medipulse_ai/features/analytics/domain/entities/health_metric.dart';
import 'package:medipulse_ai/features/analytics/domain/repositories/analytics_repository.dart';

class AnalyticsRepositoryImpl implements AnalyticsRepository {

  AnalyticsRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });
  final AnalyticsRemoteDataSource remoteDataSource;
  final AnalyticsLocalDataSource localDataSource;

  @override
  Future<Either<ApiException, HealthMetric>> recordMetric(HealthMetric metric) async {
    try {
      final metricModel = HealthMetricModel.fromEntity(metric);
      final recordedMetric = await remoteDataSource.recordMetric(metricModel);
      await localDataSource.cacheMetric(recordedMetric);
      return Right(recordedMetric.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, HealthMetric>> getMetric(String metricId) async {
    try {
      final cachedMetric = await localDataSource.getCachedMetric(metricId);
      if (cachedMetric != null) {
        return Right(cachedMetric.toEntity());
      }

      final metric = await remoteDataSource.getMetric(metricId);
      await localDataSource.cacheMetric(metric);
      return Right(metric.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<HealthMetric>>> getMetrics(
    String profileId, {
    String? metricType,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      final metrics = await remoteDataSource.getMetrics(profileId,
          metricType: metricType, startDate: startDate, endDate: endDate);
      await localDataSource.cacheMetrics(metrics);
      return Right(metrics.map((m) => m.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> deleteMetric(String metricId) async {
    try {
      await remoteDataSource.deleteMetric(metricId);
      await localDataSource.clearCachedMetric(metricId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, AnalyticsReport>> generateReport(
    String profileId,
    String reportType,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final report = await remoteDataSource.generateReport(
        profileId,
        reportType,
        startDate,
        endDate,
      );
      return Right(report.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, AnalyticsReport>> getReport(String reportId) async {
    try {
      final report = await remoteDataSource.getReport(reportId);
      return Right(report.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<AnalyticsReport>>> getReports(
    String profileId,
  ) async {
    try {
      final reports = await remoteDataSource.getReports(profileId);
      return Right(reports.map((r) => r.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> deleteReport(String reportId) async {
    try {
      await remoteDataSource.deleteReport(reportId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Map<String, dynamic>>> getDashboardSummary(
    String profileId,
  ) async {
    try {
      final summary = await remoteDataSource.getDashboardSummary(profileId);
      return Right(summary);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Map<String, dynamic>>> getMedicineAdherence(
    String profileId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final adherence = await remoteDataSource.getMedicineAdherence(
        profileId,
        startDate,
        endDate,
      );
      return Right(adherence);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Map<String, dynamic>>> getExerciseStats(
    String profileId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final stats = await remoteDataSource.getExerciseStats(
        profileId,
        startDate,
        endDate,
      );
      return Right(stats);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Map<String, dynamic>>> getDietStats(
    String profileId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final stats = await remoteDataSource.getDietStats(
        profileId,
        startDate,
        endDate,
      );
      return Right(stats);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Map<String, dynamic>>> getHealthTrends(
    String profileId,
    String metricType,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final trends = await remoteDataSource.getHealthTrends(
        profileId,
        metricType,
        startDate,
        endDate,
      );
      return Right(trends);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, String>> exportReport(
    String reportId,
    String format,
  ) async {
    try {
      final exportedData = await remoteDataSource.exportReport(reportId, format);
      return Right(exportedData);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }
}
