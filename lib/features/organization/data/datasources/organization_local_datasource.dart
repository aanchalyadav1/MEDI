import 'package:hive_flutter/hive_flutter.dart';
import 'package:medipulse_ai/features/organization/data/models/organization_model.dart';

abstract class OrganizationLocalDataSource {
  Future<void> cacheOrganization(OrganizationModel organization);
  Future<OrganizationModel?> getCachedOrganization(String orgId);
  Future<void> cacheOrganizations(List<OrganizationModel> organizations);
  Future<List<OrganizationModel>> getCachedOrganizations(String userId);
  Future<void> clearCachedOrganization(String orgId);
  Future<void> clearAllCachedOrganizations();
}

class OrganizationLocalDataSourceImpl implements OrganizationLocalDataSource {

  OrganizationLocalDataSourceImpl(this.hive);
  final HiveInterface hive;

  static const String _orgBoxName = 'organization_cache';
  static const String _orgPrefix = 'organization_';
  static const String _userOrgsPrefix = 'user_organizations_';

  @override
  Future<void> cacheOrganization(OrganizationModel organization) async {
    try {
      final box = await hive.openBox(_orgBoxName);
      await box.put('$_orgPrefix${organization.id}', organization.toJson());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<OrganizationModel?> getCachedOrganization(String orgId) async {
    try {
      final box = await hive.openBox(_orgBoxName);
      final orgData = box.get('$_orgPrefix$orgId');
      if (orgData == null) return null;
      return OrganizationModel.fromJson(orgData as Map<String, dynamic>);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> cacheOrganizations(List<OrganizationModel> organizations) async {
    try {
      final box = await hive.openBox(_orgBoxName);
      // For simplicity, just cache each organization
      for (final org in organizations) {
        await cacheOrganization(org);
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<OrganizationModel>> getCachedOrganizations(String userId) async {
    try {
      final box = await hive.openBox(_orgBoxName);
      // Return all cached organizations for now
      final orgIds = box.keys.where((key) => key.toString().startsWith(_orgPrefix)).toList();
      
      final organizations = <OrganizationModel>[];
      for (final orgId in orgIds) {
        final org = await getCachedOrganization(orgId.toString().replaceFirst(_orgPrefix, ''));
        if (org != null) {
          organizations.add(org);
        }
      }
      return organizations;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> clearCachedOrganization(String orgId) async {
    try {
      final box = await hive.openBox(_orgBoxName);
      await box.delete('$_orgPrefix$orgId');
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> clearAllCachedOrganizations() async {
    try {
      final box = await hive.openBox(_orgBoxName);
      await box.clear();
    } catch (e) {
      rethrow;
    }
  }
}
