import 'package:equatable/equatable.dart';

class PrescriptionScan extends Equatable {

  const PrescriptionScan({
    required this.id,
    required this.profileId,
    required this.imageUrl,
    this.extractedText,
    this.parsedData,
    required this.status,
    this.errorMessage,
    required this.scannedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String profileId;
  final String imageUrl;
  final String? extractedText;
  final Map<String, dynamic>? parsedData;
  final String status;
  final String? errorMessage;
  final DateTime scannedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        profileId,
        imageUrl,
        extractedText,
        parsedData,
        status,
        errorMessage,
        scannedAt,
        createdAt,
        updatedAt,
  ];

  bool get isPending => status == 'pending';
  bool get isProcessing => status == 'processing';
  bool get isCompleted => status == 'completed';
  bool get isFailed => status == 'failed';
  bool get hasExtractedText => extractedText != null && extractedText!.isNotEmpty;
  bool get hasParsedData => parsedData != null && parsedData!.isNotEmpty;
  bool get hasError => errorMessage != null && errorMessage!.isNotEmpty;

  PrescriptionScan copyWith({
    String? id,
    String? profileId,
    String? imageUrl,
    String? extractedText,
    Map<String, dynamic>? parsedData,
    String? status,
    String? errorMessage,
    DateTime? scannedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PrescriptionScan(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      imageUrl: imageUrl ?? this.imageUrl,
      extractedText: extractedText ?? this.extractedText,
      parsedData: parsedData ?? this.parsedData,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      scannedAt: scannedAt ?? this.scannedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
