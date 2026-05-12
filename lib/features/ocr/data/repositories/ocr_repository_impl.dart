import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/ocr/data/datasources/ocr_local_datasource.dart';
import 'package:medipulse_ai/features/ocr/data/datasources/ocr_remote_datasource.dart';
import 'package:medipulse_ai/features/ocr/data/models/prescription_scan_model.dart';
import 'package:medipulse_ai/features/ocr/domain/entities/parsed_medicine.dart';
import 'package:medipulse_ai/features/ocr/domain/entities/prescription_scan.dart';
import 'package:medipulse_ai/features/ocr/domain/repositories/ocr_repository.dart';

class OcrRepositoryImpl implements OcrRepository {

  OcrRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });
  final OcrRemoteDataSource remoteDataSource;
  final OcrLocalDataSource localDataSource;

  @override
  Future<Either<ApiException, PrescriptionScan>> uploadPrescription(
    String profileId,
    String imageUrl,
  ) async {
    try {
      final scan = await remoteDataSource.uploadPrescription(profileId, imageUrl);
      await localDataSource.cacheScan(scan);
      return Right(scan.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, PrescriptionScan>> processScan(String scanId) async {
    try {
      final scan = await remoteDataSource.processScan(scanId);
      await localDataSource.cacheScan(scan);
      return Right(scan.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, PrescriptionScan>> getScan(String scanId) async {
    try {
      final cachedScan = await localDataSource.getCachedScan(scanId);
      if (cachedScan != null) {
        return Right(cachedScan.toEntity());
      }

      final scan = await remoteDataSource.getScan(scanId);
      await localDataSource.cacheScan(scan);
      return Right(scan.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<PrescriptionScan>>> getScans(String profileId) async {
    try {
      final scans = await remoteDataSource.getScans(profileId);
      await localDataSource.cacheScans(scans);
      return Right(scans.map((s) => s.toEntity()).toList());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, void>> deleteScan(String scanId) async {
    try {
      await remoteDataSource.deleteScan(scanId);
      await localDataSource.clearCachedScan(scanId);
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, String>> extractText(String imageUrl) async {
    try {
      final text = await remoteDataSource.extractText(imageUrl);
      return Right(text);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<ParsedMedicine>>> parseMedicines(
    String extractedText,
  ) async {
    try {
      final medicines = await remoteDataSource.parseMedicines(extractedText);
      return Right(medicines);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, PrescriptionScan>> reprocessScan(String scanId) async {
    try {
      final scan = await remoteDataSource.reprocessScan(scanId);
      await localDataSource.cacheScan(scan);
      return Right(scan.toEntity());
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, Map<String, dynamic>>> validateParsedData(
    Map<String, dynamic> parsedData,
  ) async {
    try {
      final validation = await remoteDataSource.validateParsedData(parsedData);
      return Right(validation);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiException, String>> exportParsedData(
    String scanId,
    String format,
  ) async {
    try {
      final exportedData = await remoteDataSource.exportParsedData(scanId, format);
      return Right(exportedData);
    } on ApiException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiException(message: e.toString()));
    }
  }
}
