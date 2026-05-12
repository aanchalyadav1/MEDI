import 'package:medipulse_ai/features/auth/domain/entities/user.dart';

class UserModel extends User {

  factory UserModel.fromEntity(User user) {
    return UserModel(
      id: user.id,
      email: user.email,
      phone: user.phone,
      fullName: user.fullName,
      avatarUrl: user.avatarUrl,
      role: user.role,
      isVerified: user.isVerified,
      createdAt: user.createdAt,
      lastLogin: user.lastLogin,
      isActive: user.isActive,
      language: user.language,
      timezone: user.timezone,
    );
  }
  const UserModel({
    required super.id,
    required super.email,
    super.phone,
    required super.fullName,
    super.avatarUrl,
    required super.role,
    required super.isVerified,
    required super.createdAt,
    super.lastLogin,
    required super.isActive,
    required super.language,
    required super.timezone,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String?,
      fullName: json['full_name'] as String,
      avatarUrl: json['avatar_url'] as String?,
      role: json['role'] as String,
      isVerified: json['is_verified'] as bool? ?? false,
      createdAt: DateTime.parse(json['created_at'] as String),
      lastLogin: json['last_login'] != null
          ? DateTime.parse(json['last_login'] as String)
          : null,
      isActive: json['is_active'] as bool? ?? true,
      language: json['language'] as String? ?? 'en',
      timezone: json['timezone'] as String? ?? 'UTC',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'phone': phone,
      'full_name': fullName,
      'avatar_url': avatarUrl,
      'role': role,
      'is_verified': isVerified,
      'created_at': createdAt.toIso8601String(),
      'last_login': lastLogin?.toIso8601String(),
      'is_active': isActive,
      'language': language,
      'timezone': timezone,
    };
  }

  User toEntity() {
    return User(
      id: id,
      email: email,
      phone: phone,
      fullName: fullName,
      avatarUrl: avatarUrl,
      role: role,
      isVerified: isVerified,
      createdAt: createdAt,
      lastLogin: lastLogin,
      isActive: isActive,
      language: language,
      timezone: timezone,
    );
  }
}
