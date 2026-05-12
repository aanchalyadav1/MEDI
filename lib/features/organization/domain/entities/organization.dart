import 'package:equatable/equatable.dart';

class Organization extends Equatable {

  const Organization({
    required this.id,
    required this.name,
    required this.type,
    this.logoUrl,
    this.address,
    this.city,
    this.state,
    this.country,
    this.pincode,
    this.phone,
    this.email,
    this.website,
    this.licenseNumber,
    this.licenseExpiry,
    required this.isActive,
    required this.maxPatients,
    required this.currentPatients,
    required this.settings,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String name;
  final String type;
  final String? logoUrl;
  final String? address;
  final String? city;
  final String? state;
  final String? country;
  final String? pincode;
  final String? phone;
  final String? email;
  final String? website;
  final String? licenseNumber;
  final DateTime? licenseExpiry;
  final bool isActive;
  final int maxPatients;
  final int currentPatients;
  final Map<String, dynamic> settings;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        name,
        type,
        logoUrl,
        address,
        city,
        state,
        country,
        pincode,
        phone,
        email,
        website,
        licenseNumber,
        licenseExpiry,
        isActive,
        maxPatients,
        currentPatients,
        settings,
        createdAt,
        updatedAt,
      ];

  bool get isHospital => type == 'hospital';
  bool get isNGO => type == 'ngo';
  bool get isOrphanage => type == 'orphanage';
  bool get isOldAgeHome => type == 'old_age_home';
  bool get isClinic => type == 'clinic';
  bool get isPharmacy => type == 'pharmacy';
  bool get hasCapacity => currentPatients < maxPatients;
  double get capacityPercentage => maxPatients > 0 ? (currentPatients / maxPatients) * 100 : 0;
  bool get isLicenseExpired => licenseExpiry != null && DateTime.now().isAfter(licenseExpiry!);
  bool get isLicenseExpiringSoon {
    if (licenseExpiry == null) return false;
    final expiryDate = licenseExpiry!;
    final now = DateTime.now();
    final daysUntilExpiry = expiryDate.difference(now).inDays;
    return daysUntilExpiry > 0 && daysUntilExpiry <= 30;
  }

  Organization copyWith({
    String? id,
    String? name,
    String? type,
    String? logoUrl,
    String? address,
    String? city,
    String? state,
    String? country,
    String? pincode,
    String? phone,
    String? email,
    String? website,
    String? licenseNumber,
    DateTime? licenseExpiry,
    bool? isActive,
    int? maxPatients,
    int? currentPatients,
    Map<String, dynamic>? settings,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Organization(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      logoUrl: logoUrl ?? this.logoUrl,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      country: country ?? this.country,
      pincode: pincode ?? this.pincode,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      website: website ?? this.website,
      licenseNumber: licenseNumber ?? this.licenseNumber,
      licenseExpiry: licenseExpiry ?? this.licenseExpiry,
      isActive: isActive ?? this.isActive,
      maxPatients: maxPatients ?? this.maxPatients,
      currentPatients: currentPatients ?? this.currentPatients,
      settings: settings ?? this.settings,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
