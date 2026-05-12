import 'package:medipulse_ai/features/organization/domain/entities/organization.dart';

class OrganizationModel extends Organization {

  factory OrganizationModel.fromEntity(Organization organization) {
    return OrganizationModel(
      id: organization.id,
      name: organization.name,
      type: organization.type,
      logoUrl: organization.logoUrl,
      address: organization.address,
      city: organization.city,
      state: organization.state,
      country: organization.country,
      pincode: organization.pincode,
      phone: organization.phone,
      email: organization.email,
      website: organization.website,
      licenseNumber: organization.licenseNumber,
      licenseExpiry: organization.licenseExpiry,
      isActive: organization.isActive,
      maxPatients: organization.maxPatients,
      currentPatients: organization.currentPatients,
      settings: organization.settings,
      createdAt: organization.createdAt,
      updatedAt: organization.updatedAt,
    );
  }
  const OrganizationModel({
    required super.id,
    required super.name,
    required super.type,
    super.logoUrl,
    super.address,
    super.city,
    super.state,
    super.country,
    super.pincode,
    super.phone,
    super.email,
    super.website,
    super.licenseNumber,
    super.licenseExpiry,
    required super.isActive,
    required super.maxPatients,
    required super.currentPatients,
    required super.settings,
    required super.createdAt,
    required super.updatedAt,
  });

  factory OrganizationModel.fromJson(Map<String, dynamic> json) {
    return OrganizationModel(
      id: json['id'] as String,
      name: json['name'] as String,
      type: json['type'] as String,
      logoUrl: json['logo_url'] as String?,
      address: json['address'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      country: json['country'] as String?,
      pincode: json['pincode'] as String?,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      website: json['website'] as String?,
      licenseNumber: json['license_number'] as String?,
      licenseExpiry: json['license_expiry'] != null
          ? DateTime.parse(json['license_expiry'] as String)
          : null,
      isActive: json['is_active'] as bool? ?? true,
      maxPatients: json['max_patients'] as int? ?? 100,
      currentPatients: json['current_patients'] as int? ?? 0,
      settings: json['settings'] as Map<String, dynamic>? ?? {},
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'logo_url': logoUrl,
      'address': address,
      'city': city,
      'state': state,
      'country': country,
      'pincode': pincode,
      'phone': phone,
      'email': email,
      'website': website,
      'license_number': licenseNumber,
      'license_expiry': licenseExpiry?.toIso8601String(),
      'is_active': isActive,
      'max_patients': maxPatients,
      'current_patients': currentPatients,
      'settings': settings,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  Organization toEntity() {
    return Organization(
      id: id,
      name: name,
      type: type,
      logoUrl: logoUrl,
      address: address,
      city: city,
      state: state,
      country: country,
      pincode: pincode,
      phone: phone,
      email: email,
      website: website,
      licenseNumber: licenseNumber,
      licenseExpiry: licenseExpiry,
      isActive: isActive,
      maxPatients: maxPatients,
      currentPatients: currentPatients,
      settings: settings,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
