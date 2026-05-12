import 'package:medipulse_ai/features/analytics/domain/entities/analytics_report.dart';

class AnalyticsReportModel extends AnalyticsReport {

  factory AnalyticsReportModel.fromEntity(AnalyticsReport report) {
    return AnalyticsReportModel(
      id: report.id,
      profileId: report.profileId,
      reportType: report.reportType,
      startDate: report.startDate,
      endDate: report.endDate,
      data: report.data,
      summary: report.summary,
      createdAt: report.createdAt,
      updatedAt: report.updatedAt,
    );
  }
  const AnalyticsReportModel({
    required super.id,
    required super.profileId,
    required super.reportType,
    required super.startDate,
    required super.endDate,
    required super.data,
    super.summary,
    required super.createdAt,
    required super.updatedAt,
  });

  factory AnalyticsReportModel.fromJson(Map<String, dynamic> json) {
    return AnalyticsReportModel(
      id: json['id'] as String,
      profileId: json['profile_id'] as String,
      reportType: json['report_type'] as String,
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: DateTime.parse(json['end_date'] as String),
      data: json['data'] as Map<String, dynamic>,
      summary: json['summary'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'profile_id': profileId,
      'report_type': reportType,
      'start_date': startDate.toIso8601String(),
      'end_date': endDate.toIso8601String(),
      'data': data,
      'summary': summary,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  AnalyticsReport toEntity() {
    return AnalyticsReport(
      id: id,
      profileId: profileId,
      reportType: reportType,
      startDate: startDate,
      endDate: endDate,
      data: data,
      summary: summary,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
