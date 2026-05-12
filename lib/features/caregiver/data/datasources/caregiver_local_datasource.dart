import 'package:hive_flutter/hive_flutter.dart';
import 'package:medipulse_ai/features/caregiver/data/models/caregiver_link_model.dart';
import 'package:medipulse_ai/features/caregiver/data/models/caregiver_request_model.dart';
import 'package:medipulse_ai/features/caregiver/data/models/family_member_model.dart';

abstract class CaregiverLocalDataSource {
  Future<void> cacheCaregiverLink(CaregiverLinkModel link);
  Future<CaregiverLinkModel?> getCachedCaregiverLink(String linkId);
  Future<void> cacheCaregiverLinks(List<CaregiverLinkModel> links);
  Future<List<CaregiverLinkModel>> getCachedCaregiverLinks(String profileId);
  Future<void> clearCachedCaregiverLink(String linkId);
  Future<void> clearAllCachedCaregiverLinks();
}

class CaregiverLocalDataSourceImpl implements CaregiverLocalDataSource {

  CaregiverLocalDataSourceImpl(this.hive);
  final HiveInterface hive;

  static const String _caregiverBoxName = 'caregiver_cache';
  static const String _linkPrefix = 'caregiver_link_';
  static const String _profileLinksPrefix = 'profile_caregiver_';

  @override
  Future<void> cacheCaregiverLink(CaregiverLinkModel link) async {
    try {
      final box = await hive.openBox(_caregiverBoxName);
      await box.put('$_linkPrefix${link.id}', link.toJson());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<CaregiverLinkModel?> getCachedCaregiverLink(String linkId) async {
    try {
      final box = await hive.openBox(_caregiverBoxName);
      final linkData = box.get('$_linkPrefix$linkId');
      if (linkData == null) return null;
      return CaregiverLinkModel.fromJson(linkData as Map<String, dynamic>);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> cacheCaregiverLinks(List<CaregiverLinkModel> links) async {
    try {
      final box = await hive.openBox(_caregiverBoxName);
      final profileId = links.first.patientProfileId;
      final linkIds = links.map((l) => l.id).toList();
      await box.put('$_profileLinksPrefix$profileId', linkIds);
      
      for (final link in links) {
        await cacheCaregiverLink(link);
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<CaregiverLinkModel>> getCachedCaregiverLinks(String profileId) async {
    try {
      final box = await hive.openBox(_caregiverBoxName);
      final linkIds = box.get('$_profileLinksPrefix$profileId') as List?;
      if (linkIds == null) return [];
      
      final links = <CaregiverLinkModel>[];
      for (final linkId in linkIds) {
        final link = await getCachedCaregiverLink(linkId as String);
        if (link != null) {
          links.add(link);
        }
      }
      return links;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> clearCachedCaregiverLink(String linkId) async {
    try {
      final box = await hive.openBox(_caregiverBoxName);
      await box.delete('$_linkPrefix$linkId');
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> clearAllCachedCaregiverLinks() async {
    try {
      final box = await hive.openBox(_caregiverBoxName);
      await box.clear();
    } catch (e) {
      rethrow;
    }
  }
}
