import 'package:hive_flutter/hive_flutter.dart';
import 'package:medipulse_ai/features/emergency/data/models/emergency_contact_model.dart';

abstract class EmergencyLocalDataSource {
  Future<void> cacheContact(EmergencyContactModel contact);
  Future<EmergencyContactModel?> getCachedContact(String contactId);
  Future<void> cacheContacts(List<EmergencyContactModel> contacts);
  Future<List<EmergencyContactModel>> getCachedContacts(String profileId);
  Future<void> clearCachedContact(String contactId);
  Future<void> clearAllCachedContacts(String profileId);
}

class EmergencyLocalDataSourceImpl implements EmergencyLocalDataSource {

  EmergencyLocalDataSourceImpl(this.hive);
  final HiveInterface hive;

  static const String _emergencyBoxName = 'emergency_cache';
  static const String _contactPrefix = 'emergency_contact_';
  static const String _profileContactsPrefix = 'profile_emergency_contacts_';

  @override
  Future<void> cacheContact(EmergencyContactModel contact) async {
    try {
      final box = await hive.openBox(_emergencyBoxName);
      await box.put('$_contactPrefix${contact.id}', contact.toJson());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<EmergencyContactModel?> getCachedContact(String contactId) async {
    try {
      final box = await hive.openBox(_emergencyBoxName);
      final contactData = box.get('$_contactPrefix$contactId');
      if (contactData == null) return null;
      return EmergencyContactModel.fromJson(contactData as Map<String, dynamic>);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> cacheContacts(List<EmergencyContactModel> contacts) async {
    try {
      final box = await hive.openBox(_emergencyBoxName);
      final profileId = contacts.first.profileId;
      final contactIds = contacts.map((c) => c.id).toList();
      await box.put('$_profileContactsPrefix$profileId', contactIds);
      
      for (final contact in contacts) {
        await cacheContact(contact);
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<EmergencyContactModel>> getCachedContacts(String profileId) async {
    try {
      final box = await hive.openBox(_emergencyBoxName);
      final contactIds = box.get('$_profileContactsPrefix$profileId') as List?;
      if (contactIds == null) return [];
      
      final contacts = <EmergencyContactModel>[];
      for (final contactId in contactIds) {
        final contact = await getCachedContact(contactId as String);
        if (contact != null) {
          contacts.add(contact);
        }
      }
      return contacts;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> clearCachedContact(String contactId) async {
    try {
      final box = await hive.openBox(_emergencyBoxName);
      await box.delete('$_contactPrefix$contactId');
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> clearAllCachedContacts(String profileId) async {
    try {
      final box = await hive.openBox(_emergencyBoxName);
      final contactIds = box.get('$_profileContactsPrefix$profileId') as List?;
      if (contactIds != null) {
        for (final contactId in contactIds) {
          await box.delete('$_contactPrefix$contactId');
        }
        await box.delete('$_profileContactsPrefix$profileId');
      }
    } catch (e) {
      rethrow;
    }
  }
}
