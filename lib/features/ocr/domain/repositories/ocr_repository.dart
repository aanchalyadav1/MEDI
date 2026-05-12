import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/ocr/domain/entities/parsed_medicine.dart';
import 'package:medipulse_ai/features/ocr/domain/entities/prescription_scan.dart';

abstract class OcrRepository {
  // Prescription Scanning
  Future<Either<ApiException, PrescriptionScan>> uploadPrescription(
    String profileId,
    String imageUrl,
  );

  Future<Either<ApiException, PrescriptionScan>> processScan(String scanId);

  Future<Either<ApiException, PrescriptionScan>> getScan(String scanId);

  Future<Either<ApiException, List<PrescriptionScan>>> getScans(String profileId);

  Future<Either<ApiException, void>> deleteScan(String scanId);

  // OCR Processing
  Future<Either<ApiException, String>> extractText(String imageUrl);

  Future<Either<ApiException, List<ParsedMedicine>>> parseMedicines(
    String extractedText,
  );

  Future<Either<ApiException, PrescriptionScan>> reprocessScan(String scanId);

  // Validation
  Future<Either<ApiException, Map<String, dynamic>>> validateParsedData(
    Map<String, dynamic> parsedData,
  );

  // Export
  Future<Either<ApiException, String>> exportParsedData(
    String scanId,
    String format,
  );
}
