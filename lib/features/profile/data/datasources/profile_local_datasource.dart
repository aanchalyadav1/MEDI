import 'package:hive_flutter/hive_flutter.dart';
import 'package:medipulse_ai/features/profile/data/models/emergency_contact_model.dart';
import 'package:medipulse_ai/features/profile/data/models/medical_history_model.dart';
import 'package:medipulse_ai/features/profile/data/models/patient_profile_model.dart';

abstract class ProfileLocalDataSource {
  Future<void> cacheProfile(PatientProfileModel profile);
  Future<PatientProfileModel?> getCachedProfile(String profileId);
  Future<void> cacheProfiles(List<PatientProfileModel> profiles);
  Future<List<PatientProfileModel>> getCachedProfiles(String userId);
  Future<void> clearCachedProfile(String profileId);
  Future<void> clearAllCachedProfiles();
}

class ProfileLocalDataSourceImpl implements ProfileLocalDataSource {

  ProfileLocalDataSourceImpl(this.hive);
  final HiveInterface hive;

  static const String _profilesBoxName = 'profiles_cache';
  static const String _profilePrefix = 'profile_';
  static const String _userProfilesPrefix = 'user_profiles_';

  @override
  Future<void> cacheProfile(PatientProfileModel profile) async {
    try {
      final box = await hive.openBox(_profilesBoxName);
      await box.put('$_profilePrefix${profile.id}', profile.toJson());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<PatientProfileModel?> getCachedProfile(String profileId) async {
    try {
      final box = await hive.openBox(_profilesBoxName);
      final profileData = box.get('$_profilePrefix$profileId');
      if (profileData == null) return null;
      return PatientProfileModel.fromJson(profileData as Map<String, dynamic>);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> cacheProfiles(List<PatientProfileModel> profiles) async {
    try {
      final box = await hive.openBox(_profilesBoxName);
      final userId = profiles.first.userId;
      final profileIds = profiles.map((p) => p.id).toList();
      await box.put('$_userProfilesPrefix$userId', profileIds);
      
      for (final profile in profiles) {
        await cacheProfile(profile);
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<PatientProfileModel>> getCachedProfiles(String userId) async {
    try {
      final box = await hive.openBox(_profilesBoxName);
      final profileIds = box.get('$_userProfilesPrefix$userId') as List?;
      if (profileIds == null) return [];
      
      final profiles = <PatientProfileModel>[];
      for (final profileId in profileIds) {
        final profile = await getCachedProfile(profileId as String);
        if (profile != null) {
          profiles.add(profile);
        }
      }
      return profiles;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> clearCachedProfile(String profileId) async {
    try {
      final box = await hive.openBox(_profilesBoxName);
      await box.delete('$_profilePrefix$profileId');
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> clearAllCachedProfiles() async {
    try {
      final box = await hive.openBox(_profilesBoxName);
      await box.clear();
    } catch (e) {
      rethrow;
    }
  }
}
