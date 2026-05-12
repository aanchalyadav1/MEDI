import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/ocr/domain/entities/prescription_scan.dart';
import 'package:medipulse_ai/features/ocr/domain/repositories/ocr_repository.dart';

class UploadPrescriptionUseCase {

  UploadPrescriptionUseCase(this.repository);
  final OcrRepository repository;

  Future<Either<ApiException, PrescriptionScan>> call(
    String profileId,
    String imageUrl,
  ) {
    return repository.uploadPrescription(profileId, imageUrl);
  }
}
