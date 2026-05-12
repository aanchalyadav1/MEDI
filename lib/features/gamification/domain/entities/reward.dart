import 'package:equatable/equatable.dart';

class Reward extends Equatable {

  const Reward({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.pointsCost,
    this.imageUrl,
    required this.isActive,
    this.maxRedemptions,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String name;
  final String description;
  final String type;
  final int pointsCost;
  final String? imageUrl;
  final bool isActive;
  final int? maxRedemptions;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        type,
        pointsCost,
        imageUrl,
        isActive,
        maxRedemptions,
        createdAt,
        updatedAt,
  ];

  bool get isBadge => type == 'badge';
  bool get isTheme => type == 'theme';
  bool get isAvatar => type == 'avatar';
  bool get isDiscount => type == 'discount';
  bool get isUnlimited => maxRedemptions == null;

  Reward copyWith({
    String? id,
    String? name,
    String? description,
    String? type,
    int? pointsCost,
    String? imageUrl,
    bool? isActive,
    int? maxRedemptions,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Reward(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      type: type ?? this.type,
      pointsCost: pointsCost ?? this.pointsCost,
      imageUrl: imageUrl ?? this.imageUrl,
      isActive: isActive ?? this.isActive,
      maxRedemptions: maxRedemptions ?? this.maxRedemptions,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
