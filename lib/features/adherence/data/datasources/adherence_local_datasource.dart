import 'package:hive_flutter/hive_flutter.dart';
import 'package:medipulse_ai/features/adherence/data/models/adherence_record_model.dart';

abstract class AdherenceLocalDataSource {
  Future<void> cacheAdherenceRecord(AdherenceRecordModel record);
  Future<AdherenceRecordModel?> getCachedAdherenceRecord(String recordId);
  Future<void> cacheAdherenceRecords(List<AdherenceRecordModel> records);
  Future<List<AdherenceRecordModel>> getCachedAdherenceRecords(String profileId);
  Future<void> clearCachedAdherenceRecord(String recordId);
  Future<void> clearAllCachedAdherenceRecords();
}

class AdherenceLocalDataSourceImpl implements AdherenceLocalDataSource {

  AdherenceLocalDataSourceImpl(this.hive);
  final HiveInterface hive;

  static const String _adherenceBoxName = 'adherence_cache';
  static const String _recordPrefix = 'adherence_record_';
  static const String _userRecordsPrefix = 'user_adherence_';

  @override
  Future<void> cacheAdherenceRecord(AdherenceRecordModel record) async {
    try {
      final box = await hive.openBox(_adherenceBoxName);
      await box.put('$_recordPrefix${record.id}', record.toJson());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<AdherenceRecordModel?> getCachedAdherenceRecord(String recordId) async {
    try {
      final box = await hive.openBox(_adherenceBoxName);
      final recordData = box.get('$_recordPrefix$recordId');
      if (recordData == null) return null;
      return AdherenceRecordModel.fromJson(recordData as Map<String, dynamic>);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> cacheAdherenceRecords(List<AdherenceRecordModel> records) async {
    try {
      final box = await hive.openBox(_adherenceBoxName);
      final profileId = records.first.profileId;
      final recordIds = records.map((r) => r.id).toList();
      await box.put('$_userRecordsPrefix$profileId', recordIds);
      
      for (final record in records) {
        await cacheAdherenceRecord(record);
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<AdherenceRecordModel>> getCachedAdherenceRecords(String profileId) async {
    try {
      final box = await hive.openBox(_adherenceBoxName);
      final recordIds = box.get('$_userRecordsPrefix$profileId') as List?;
      if (recordIds == null) return [];
      
      final records = <AdherenceRecordModel>[];
      for (final recordId in recordIds) {
        final record = await getCachedAdherenceRecord(recordId as String);
        if (record != null) {
          records.add(record);
        }
      }
      return records;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> clearCachedAdherenceRecord(String recordId) async {
    try {
      final box = await hive.openBox(_adherenceBoxName);
      await box.delete('$_recordPrefix$recordId');
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> clearAllCachedAdherenceRecords() async {
    try {
      final box = await hive.openBox(_adherenceBoxName);
      await box.clear();
    } catch (e) {
      rethrow;
    }
  }
}
