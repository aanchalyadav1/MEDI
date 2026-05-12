import 'package:equatable/equatable.dart';
import 'package:medipulse_ai/features/medicine/domain/entities/medicine_timing.dart';

class Medicine extends Equatable {

  const Medicine({
    required this.id,
    required this.profileId,
    required this.medicineName,
    this.genericName,
    this.brandName,
    required this.medicineType,
    required this.dosage,
    required this.dosageUnit,
    this.strength,
    this.instructions,
    this.prescribedBy,
    this.prescriptionDate,
    required this.startDate,
    this.endDate,
    required this.totalQuantity,
    required this.currentStock,
    required this.refillThreshold,
    this.medicineImageUrl,
    required this.isActive,
    this.notes,
    required this.timings,
    required this.createdAt,
    required this.updatedAt,
    required this.syncStatus,
  });
  final String id;
  final String profileId;
  final String medicineName;
  final String? genericName;
  final String? brandName;
  final String medicineType;
  final String dosage;
  final String dosageUnit;
  final String? strength;
  final String? instructions;
  final String? prescribedBy;
  final DateTime? prescriptionDate;
  final DateTime startDate;
  final DateTime? endDate;
  final int totalQuantity;
  final int currentStock;
  final int refillThreshold;
  final String? medicineImageUrl;
  final bool isActive;
  final String? notes;
  final List<MedicineTiming> timings;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String syncStatus;

  @override
  List<Object?> get props => [
        id,
        profileId,
        medicineName,
        genericName,
        brandName,
        medicineType,
        dosage,
        dosageUnit,
        strength,
        instructions,
        prescribedBy,
        prescriptionDate,
        startDate,
        endDate,
        totalQuantity,
        currentStock,
        refillThreshold,
        medicineImageUrl,
        isActive,
        notes,
        timings,
        createdAt,
        updatedAt,
        syncStatus,
  ];

  bool get needsRefill => currentStock <= refillThreshold;
  bool get isExpired => endDate != null && DateTime.now().isAfter(endDate!);
  bool get isLowStock => currentStock <= (refillThreshold * 2);
  double get stockPercentage => totalQuantity > 0 ? (currentStock / totalQuantity) * 100 : 0;

  String get displayName {
    if (brandName != null && brandName!.isNotEmpty) {
      return '$brandName ($medicineName)';
    }
    return medicineName;
  }

  Medicine copyWith({
    String? id,
    String? profileId,
    String? medicineName,
    String? genericName,
    String? brandName,
    String? medicineType,
    String? dosage,
    String? dosageUnit,
    String? strength,
    String? instructions,
    String? prescribedBy,
    DateTime? prescriptionDate,
    DateTime? startDate,
    DateTime? endDate,
    int? totalQuantity,
    int? currentStock,
    int? refillThreshold,
    String? medicineImageUrl,
    bool? isActive,
    String? notes,
    List<MedicineTiming>? timings,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? syncStatus,
  }) {
    return Medicine(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      medicineName: medicineName ?? this.medicineName,
      genericName: genericName ?? this.genericName,
      brandName: brandName ?? this.brandName,
      medicineType: medicineType ?? this.medicineType,
      dosage: dosage ?? this.dosage,
      dosageUnit: dosageUnit ?? this.dosageUnit,
      strength: strength ?? this.strength,
      instructions: instructions ?? this.instructions,
      prescribedBy: prescribedBy ?? this.prescribedBy,
      prescriptionDate: prescriptionDate ?? this.prescriptionDate,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      totalQuantity: totalQuantity ?? this.totalQuantity,
      currentStock: currentStock ?? this.currentStock,
      refillThreshold: refillThreshold ?? this.refillThreshold,
      medicineImageUrl: medicineImageUrl ?? this.medicineImageUrl,
      isActive: isActive ?? this.isActive,
      notes: notes ?? this.notes,
      timings: timings ?? this.timings,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
    );
  }
}
