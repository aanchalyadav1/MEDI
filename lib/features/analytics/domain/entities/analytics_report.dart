import 'package:equatable/equatable.dart';

class AnalyticsReport extends Equatable {

  const AnalyticsReport({
    required this.id,
    required this.profileId,
    required this.reportType,
    required this.startDate,
    required this.endDate,
    required this.data,
    this.summary,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String profileId;
  final String reportType;
  final DateTime startDate;
  final DateTime endDate;
  final Map<String, dynamic> data;
  final String? summary;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        profileId,
        reportType,
        startDate,
        endDate,
        data,
        summary,
        createdAt,
        updatedAt,
  ];

  bool get isDaily => reportType == 'daily';
  bool get isWeekly => reportType == 'weekly';
  bool get isMonthly => reportType == 'monthly';
  bool get isYearly => reportType == 'yearly';

  AnalyticsReport copyWith({
    String? id,
    String? profileId,
    String? reportType,
    DateTime? startDate,
    DateTime? endDate,
    Map<String, dynamic>? data,
    String? summary,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AnalyticsReport(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      reportType: reportType ?? this.reportType,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      data: data ?? this.data,
      summary: summary ?? this.summary,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
