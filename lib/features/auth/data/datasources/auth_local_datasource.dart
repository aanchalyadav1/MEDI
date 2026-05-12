import 'package:hive_flutter/hive_flutter.dart';
import 'package:medipulse_ai/features/auth/data/models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheUser(UserModel user);
  Future<UserModel?> getCachedUser();
  Future<void> clearCachedUser();
  Future<void> cacheToken(String token);
  Future<String?> getCachedToken();
  Future<void> clearCachedToken();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {

  AuthLocalDataSourceImpl(this.hive);
  final HiveInterface hive;

  static const String _userBoxName = 'user_cache';
  static const String _userKey = 'cached_user';
  static const String _tokenKey = 'auth_token';

  @override
  Future<void> cacheUser(UserModel user) async {
    try {
      final box = await hive.openBox(_userBoxName);
      await box.put(_userKey, user.toJson());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<UserModel?> getCachedUser() async {
    try {
      final box = await hive.openBox(_userBoxName);
      final userData = box.get(_userKey);
      if (userData == null) return null;
      return UserModel.fromJson(userData as Map<String, dynamic>);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> clearCachedUser() async {
    try {
      final box = await hive.openBox(_userBoxName);
      await box.delete(_userKey);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> cacheToken(String token) async {
    try {
      final box = await hive.openBox(_userBoxName);
      await box.put(_tokenKey, token);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<String?> getCachedToken() async {
    try {
      final box = await hive.openBox(_userBoxName);
      return box.get(_tokenKey) as String?;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> clearCachedToken() async {
    try {
      final box = await hive.openBox(_userBoxName);
      await box.delete(_tokenKey);
    } catch (e) {
      rethrow;
    }
  }
}
