import 'package:equatable/equatable.dart';

class Streak extends Equatable {

  const Streak({
    required this.id,
    required this.profileId,
    required this.startDate,
    this.endDate,
    required this.days,
    required this.type,
    required this.isActive,
    required this.createdAt,
  });
  final String id;
  final String profileId;
  final DateTime startDate;
  final DateTime? endDate;
  final int days;
  final String type;
  final bool isActive;
  final DateTime createdAt;

  @override
  List<Object?> get props => [
        id,
        profileId,
        startDate,
        endDate,
        days,
        type,
        isActive,
        createdAt,
      ];

  bool get isPerfectStreak => type == 'perfect';
  bool get isGoodStreak => type == 'good';
  bool get isAnyStreak => type == 'any';

  Streak copyWith({
    String? id,
    String? profileId,
    DateTime? startDate,
    DateTime? endDate,
    int? days,
    String? type,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return Streak(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      days: days ?? this.days,
      type: type ?? this.type,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
