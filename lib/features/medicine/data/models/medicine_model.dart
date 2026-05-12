import 'package:medipulse_ai/features/medicine/data/models/medicine_timing_model.dart';
import 'package:medipulse_ai/features/medicine/domain/entities/medicine.dart';
import 'package:medipulse_ai/features/medicine/domain/entities/medicine_timing.dart';

class MedicineModel extends Medicine {

  factory MedicineModel.fromEntity(Medicine medicine) {
    return MedicineModel(
      id: medicine.id,
      profileId: medicine.profileId,
      medicineName: medicine.medicineName,
      genericName: medicine.genericName,
      brandName: medicine.brandName,
      medicineType: medicine.medicineType,
      dosage: medicine.dosage,
      dosageUnit: medicine.dosageUnit,
      strength: medicine.strength,
      instructions: medicine.instructions,
      prescribedBy: medicine.prescribedBy,
      prescriptionDate: medicine.prescriptionDate,
      startDate: medicine.startDate,
      endDate: medicine.endDate,
      totalQuantity: medicine.totalQuantity,
      currentStock: medicine.currentStock,
      refillThreshold: medicine.refillThreshold,
      medicineImageUrl: medicine.medicineImageUrl,
      isActive: medicine.isActive,
      notes: medicine.notes,
      timings: medicine.timings
          .map((t) => MedicineTimingModel.fromEntity(t))
          .toList(),
      createdAt: medicine.createdAt,
      updatedAt: medicine.updatedAt,
      syncStatus: medicine.syncStatus,
    );
  }
  const MedicineModel({
    required super.id,
    required super.profileId,
    required super.medicineName,
    super.genericName,
    super.brandName,
    required super.medicineType,
    required super.dosage,
    required super.dosageUnit,
    super.strength,
    super.instructions,
    super.prescribedBy,
    super.prescriptionDate,
    required super.startDate,
    super.endDate,
    required super.totalQuantity,
    required super.currentStock,
    required super.refillThreshold,
    super.medicineImageUrl,
    required super.isActive,
    super.notes,
    required super.timings,
    required super.createdAt,
    required super.updatedAt,
    required super.syncStatus,
  });

  factory MedicineModel.fromJson(Map<String, dynamic> json) {
    return MedicineModel(
      id: json['id'] as String,
      profileId: json['profile_id'] as String,
      medicineName: json['medicine_name'] as String,
      genericName: json['generic_name'] as String?,
      brandName: json['brand_name'] as String?,
      medicineType: json['medicine_type'] as String,
      dosage: json['dosage'] as String,
      dosageUnit: json['dosage_unit'] as String,
      strength: json['strength'] as String?,
      instructions: json['instructions'] as String?,
      prescribedBy: json['prescribed_by'] as String?,
      prescriptionDate: json['prescription_date'] != null
          ? DateTime.parse(json['prescription_date'] as String)
          : null,
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: json['end_date'] != null
          ? DateTime.parse(json['end_date'] as String)
          : null,
      totalQuantity: json['total_quantity'] as int,
      currentStock: json['current_stock'] as int? ?? 0,
      refillThreshold: json['refill_threshold'] as int? ?? 10,
      medicineImageUrl: json['medicine_image_url'] as String?,
      isActive: json['is_active'] as bool? ?? true,
      notes: json['notes'] as String?,
      timings: json['timings'] != null
          ? (json['timings'] as List)
              .map((e) => MedicineTimingModel.fromJson(e as Map<String, dynamic>))
              .toList()
          : [],
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      syncStatus: json['sync_status'] as String? ?? 'synced',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'profile_id': profileId,
      'medicine_name': medicineName,
      'generic_name': genericName,
      'brand_name': brandName,
      'medicine_type': medicineType,
      'dosage': dosage,
      'dosage_unit': dosageUnit,
      'strength': strength,
      'instructions': instructions,
      'prescribed_by': prescribedBy,
      'prescription_date': prescriptionDate?.toIso8601String(),
      'start_date': startDate.toIso8601String(),
      'end_date': endDate?.toIso8601String(),
      'total_quantity': totalQuantity,
      'current_stock': currentStock,
      'refill_threshold': refillThreshold,
      'medicine_image_url': medicineImageUrl,
      'is_active': isActive,
      'notes': notes,
      'timings': timings
          .map((t) => (t as MedicineTimingModel).toJson())
          .toList(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'sync_status': syncStatus,
    };
  }

  @override
  Medicine toEntity() {
    return Medicine(
      id: id,
      profileId: profileId,
      medicineName: medicineName,
      genericName: genericName,
      brandName: brandName,
      medicineType: medicineType,
      dosage: dosage,
      dosageUnit: dosageUnit,
      strength: strength,
      instructions: instructions,
      prescribedBy: prescribedBy,
      prescriptionDate: prescriptionDate,
      startDate: startDate,
      endDate: endDate,
      totalQuantity: totalQuantity,
      currentStock: currentStock,
      refillThreshold: refillThreshold,
      medicineImageUrl: medicineImageUrl,
      isActive: isActive,
      notes: notes,
      timings: timings.map((t) => t.toEntity()).toList(),
      createdAt: createdAt,
      updatedAt: updatedAt,
      syncStatus: syncStatus,
    );
  }
}
