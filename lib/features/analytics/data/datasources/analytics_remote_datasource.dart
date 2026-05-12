import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/analytics/data/models/analytics_report_model.dart';
import 'package:medipulse_ai/features/analytics/data/models/health_metric_model.dart';

abstract class AnalyticsRemoteDataSource {
  Future<HealthMetricModel> recordMetric(HealthMetricModel metric);
  Future<HealthMetricModel> getMetric(String metricId);
  Future<List<HealthMetricModel>> getMetrics(String profileId,
      {String? metricType, DateTime? startDate, DateTime? endDate});
  Future<void> deleteMetric(String metricId);
  Future<AnalyticsReportModel> generateReport(
    String profileId,
    String reportType,
    DateTime startDate,
    DateTime endDate,
  );
  Future<AnalyticsReportModel> getReport(String reportId);
  Future<List<AnalyticsReportModel>> getReports(String profileId);
  Future<void> deleteReport(String reportId);
  Future<Map<String, dynamic>> getDashboardSummary(String profileId);
  Future<Map<String, dynamic>> getMedicineAdherence(
    String profileId,
    DateTime startDate,
    DateTime endDate,
  );
  Future<Map<String, dynamic>> getExerciseStats(
    String profileId,
    DateTime startDate,
    DateTime endDate,
  );
  Future<Map<String, dynamic>> getDietStats(
    String profileId,
    DateTime startDate,
    DateTime endDate,
  );
  Future<Map<String, dynamic>> getHealthTrends(
    String profileId,
    String metricType,
    DateTime startDate,
    DateTime endDate,
  );
  Future<String> exportReport(String reportId, String format);
}

class AnalyticsRemoteDataSourceImpl implements AnalyticsRemoteDataSource {

  AnalyticsRemoteDataSourceImpl(this.supabaseClient);
  final SupabaseClient supabaseClient;

  @override
  Future<HealthMetricModel> recordMetric(HealthMetricModel metric) async {
    try {
      final response = await supabaseClient.from('health_metrics').insert({
        'profile_id': metric.profileId,
        'metric_type': metric.metricType,
        'value': metric.value,
        'unit': metric.unit,
        'recorded_at': metric.recordedAt.toIso8601String(),
        'metadata': metric.metadata,
      }).select().single();

      return HealthMetricModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<HealthMetricModel> getMetric(String metricId) async {
    try {
      final response = await supabaseClient
          .from('health_metrics')
          .select()
          .eq('id', metricId)
          .single();

      return HealthMetricModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<HealthMetricModel>> getMetrics(String profileId,
      {String? metricType, DateTime? startDate, DateTime? endDate}) async {
    try {
      var query = supabaseClient
          .from('health_metrics')
          .select()
          .eq('profile_id', profileId);

      if (metricType != null) {
        query = query.eq('metric_type', metricType);
      }
      if (startDate != null) {
        query = query.gte('recorded_at', startDate.toIso8601String());
      }
      if (endDate != null) {
        query = query.lte('recorded_at', endDate.toIso8601String());
      }

      final response = await query.order('recorded_at', ascending: false);

      return response
          .map((e) => HealthMetricModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> deleteMetric(String metricId) async {
    try {
      await supabaseClient.from('health_metrics').delete().eq('id', metricId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<AnalyticsReportModel> generateReport(
    String profileId,
    String reportType,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final data = await _generateReportData(profileId, reportType, startDate, endDate);

      final response = await supabaseClient.from('analytics_reports').insert({
        'profile_id': profileId,
        'report_type': reportType,
        'start_date': startDate.toIso8601String(),
        'end_date': endDate.toIso8601String(),
        'data': data,
        'summary': _generateSummary(data),
      }).select().single();

      return AnalyticsReportModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  Future<Map<String, dynamic>> _generateReportData(
    String profileId,
    String reportType,
    DateTime startDate,
    DateTime endDate,
  ) async {
    final medicineAdherence = await getMedicineAdherence(profileId, startDate, endDate);
    final exerciseStats = await getExerciseStats(profileId, startDate, endDate);
    final dietStats = await getDietStats(profileId, startDate, endDate);

    return {
      'medicine_adherence': medicineAdherence,
      'exercise_stats': exerciseStats,
      'diet_stats': dietStats,
      'report_type': reportType,
    };
  }

  String _generateSummary(Map<String, dynamic> data) {
    final adherence = data['medicine_adherence']['adherence_percentage'] as double? ?? 0;
    return 'Overall medicine adherence: ${adherence.toStringAsFixed(1)}%';
  }

  @override
  Future<AnalyticsReportModel> getReport(String reportId) async {
    try {
      final response = await supabaseClient
          .from('analytics_reports')
          .select()
          .eq('id', reportId)
          .single();

      return AnalyticsReportModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<AnalyticsReportModel>> getReports(String profileId) async {
    try {
      final response = await supabaseClient
          .from('analytics_reports')
          .select()
          .eq('profile_id', profileId)
          .order('created_at', ascending: false);

      return response
          .map((e) => AnalyticsReportModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> deleteReport(String reportId) async {
    try {
      await supabaseClient.from('analytics_reports').delete().eq('id', reportId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> getDashboardSummary(String profileId) async {
    try {
      final now = DateTime.now();
      final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
      final startOfMonth = DateTime(now.year, now.month, 1);

      final weeklyAdherence = await getMedicineAdherence(profileId, startOfWeek, now);
      final monthlyAdherence = await getMedicineAdherence(profileId, startOfMonth, now);

      return {
        'weekly_adherence': weeklyAdherence,
        'monthly_adherence': monthlyAdherence,
        'generated_at': now.toIso8601String(),
      };
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> getMedicineAdherence(
    String profileId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      // Simulated data - in real implementation, query medicine_intake table
      const totalDoses = 30;
      const takenDoses = 27;
      const missedDoses = 3;
      final adherencePercentage = (takenDoses / totalDoses) * 100;

      return {
        'total_doses': totalDoses,
        'taken_doses': takenDoses,
        'missed_doses': missedDoses,
        'adherence_percentage': adherencePercentage,
        'start_date': startDate.toIso8601String(),
        'end_date': endDate.toIso8601String(),
      };
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> getExerciseStats(
    String profileId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      // Simulated data
      return {
        'total_sessions': 12,
        'completed_sessions': 10,
        'total_duration_minutes': 360,
        'total_calories_burned': 2400,
        'start_date': startDate.toIso8601String(),
        'end_date': endDate.toIso8601String(),
      };
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> getDietStats(
    String profileId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      // Simulated data
      return {
        'total_meals_logged': 84,
        'average_daily_calories': 1850,
        'average_protein': 85,
        'average_carbs': 180,
        'average_fat': 65,
        'start_date': startDate.toIso8601String(),
        'end_date': endDate.toIso8601String(),
      };
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> getHealthTrends(
    String profileId,
    String metricType,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final metrics = await getMetrics(profileId,
          metricType: metricType, startDate: startDate, endDate: endDate);

      final values = metrics.map((m) => m.value).toList();
      final average = values.isEmpty
          ? 0.0
          : values.reduce((a, b) => a + b) / values.length;
      final min = values.isEmpty ? 0.0 : values.reduce((a, b) => a < b ? a : b);
      final max = values.isEmpty ? 0.0 : values.reduce((a, b) => a > b ? a : b);

      return {
        'metric_type': metricType,
        'average': average,
        'min': min,
        'max': max,
        'data_points': values.length,
        'start_date': startDate.toIso8601String(),
        'end_date': endDate.toIso8601String(),
      };
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<String> exportReport(String reportId, String format) async {
    try {
      final report = await getReport(reportId);
      
      if (format == 'json') {
        return report.toJson().toString();
      } else if (format == 'csv') {
        // Simulated CSV export
        return 'report_type,start_date,end_date\n${report.reportType},${report.startDate},${report.endDate}';
      } else {
        throw const ApiException(message: 'Unsupported format', statusCode: 400);
      }
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }
}
