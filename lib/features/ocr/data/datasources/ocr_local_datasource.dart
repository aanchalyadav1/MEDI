import 'package:hive_flutter/hive_flutter.dart';
import 'package:medipulse_ai/features/ocr/data/models/prescription_scan_model.dart';

abstract class OcrLocalDataSource {
  Future<void> cacheScan(PrescriptionScanModel scan);
  Future<PrescriptionScanModel?> getCachedScan(String scanId);
  Future<void> cacheScans(List<PrescriptionScanModel> scans);
  Future<List<PrescriptionScanModel>> getCachedScans(String profileId);
  Future<void> clearCachedScan(String scanId);
  Future<void> clearAllCachedScans(String profileId);
}

class OcrLocalDataSourceImpl implements OcrLocalDataSource {

  OcrLocalDataSourceImpl(this.hive);
  final HiveInterface hive;

  static const String _ocrBoxName = 'ocr_cache';
  static const String _scanPrefix = 'prescription_scan_';
  static const String _profileScansPrefix = 'profile_prescription_scans_';

  @override
  Future<void> cacheScan(PrescriptionScanModel scan) async {
    try {
      final box = await hive.openBox(_ocrBoxName);
      await box.put('$_scanPrefix${scan.id}', scan.toJson());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<PrescriptionScanModel?> getCachedScan(String scanId) async {
    try {
      final box = await hive.openBox(_ocrBoxName);
      final scanData = box.get('$_scanPrefix$scanId');
      if (scanData == null) return null;
      return PrescriptionScanModel.fromJson(scanData as Map<String, dynamic>);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> cacheScans(List<PrescriptionScanModel> scans) async {
    try {
      final box = await hive.openBox(_ocrBoxName);
      final profileId = scans.first.profileId;
      final scanIds = scans.map((s) => s.id).toList();
      await box.put('$_profileScansPrefix$profileId', scanIds);
      
      for (final scan in scans) {
        await cacheScan(scan);
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<PrescriptionScanModel>> getCachedScans(String profileId) async {
    try {
      final box = await hive.openBox(_ocrBoxName);
      final scanIds = box.get('$_profileScansPrefix$profileId') as List?;
      if (scanIds == null) return [];
      
      final scans = <PrescriptionScanModel>[];
      for (final scanId in scanIds) {
        final scan = await getCachedScan(scanId as String);
        if (scan != null) {
          scans.add(scan);
        }
      }
      return scans;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> clearCachedScan(String scanId) async {
    try {
      final box = await hive.openBox(_ocrBoxName);
      await box.delete('$_scanPrefix$scanId');
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> clearAllCachedScans(String profileId) async {
    try {
      final box = await hive.openBox(_ocrBoxName);
      final scanIds = box.get('$_profileScansPrefix$profileId') as List?;
      if (scanIds != null) {
        for (final scanId in scanIds) {
          await box.delete('$_scanPrefix$scanId');
        }
        await box.delete('$_profileScansPrefix$profileId');
      }
    } catch (e) {
      rethrow;
    }
  }
}
