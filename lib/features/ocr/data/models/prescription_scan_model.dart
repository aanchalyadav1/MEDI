import 'package:medipulse_ai/features/ocr/domain/entities/prescription_scan.dart';

class PrescriptionScanModel extends PrescriptionScan {

  factory PrescriptionScanModel.fromEntity(PrescriptionScan scan) {
    return PrescriptionScanModel(
      id: scan.id,
      profileId: scan.profileId,
      imageUrl: scan.imageUrl,
      extractedText: scan.extractedText,
      parsedData: scan.parsedData,
      status: scan.status,
      errorMessage: scan.errorMessage,
      scannedAt: scan.scannedAt,
      createdAt: scan.createdAt,
      updatedAt: scan.updatedAt,
    );
  }
  const PrescriptionScanModel({
    required super.id,
    required super.profileId,
    required super.imageUrl,
    super.extractedText,
    super.parsedData,
    required super.status,
    super.errorMessage,
    required super.scannedAt,
    required super.createdAt,
    required super.updatedAt,
  });

  factory PrescriptionScanModel.fromJson(Map<String, dynamic> json) {
    return PrescriptionScanModel(
      id: json['id'] as String,
      profileId: json['profile_id'] as String,
      imageUrl: json['image_url'] as String,
      extractedText: json['extracted_text'] as String?,
      parsedData: json['parsed_data'] as Map<String, dynamic>?,
      status: json['status'] as String,
      errorMessage: json['error_message'] as String?,
      scannedAt: DateTime.parse(json['scanned_at'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'profile_id': profileId,
      'image_url': imageUrl,
      'extracted_text': extractedText,
      'parsed_data': parsedData,
      'status': status,
      'error_message': errorMessage,
      'scanned_at': scannedAt.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  PrescriptionScan toEntity() {
    return PrescriptionScan(
      id: id,
      profileId: profileId,
      imageUrl: imageUrl,
      extractedText: extractedText,
      parsedData: parsedData,
      status: status,
      errorMessage: errorMessage,
      scannedAt: scannedAt,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
