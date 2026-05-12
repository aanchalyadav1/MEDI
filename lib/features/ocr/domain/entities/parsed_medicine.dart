import 'package:equivalent/equatable.dart';

class ParsedMedicine extends Equatable {

  const ParsedMedicine({
    required this.name,
    this.dosage,
    this.frequency,
    this.duration,
    this.instructions,
    this.quantity,
    this.unit,
    required this.confidence,
  });
  final String name;
  final String? dosage;
  final String? frequency;
  final String? duration;
  final String? instructions;
  final double? quantity;
  final String? unit;
  final double confidence;

  @override
  List<Object?> get props => [
        name,
        dosage,
        frequency,
        duration,
        instructions,
        quantity,
        unit,
        confidence,
  ];

  bool get isHighConfidence => confidence >= 0.8;
  bool get isMediumConfidence => confidence >= 0.5 && confidence < 0.8;
  bool get isLowConfidence => confidence < 0.5;
  bool get hasDosage => dosage != null && dosage!.isNotEmpty;
  bool get hasFrequency => frequency != null && frequency!.isNotEmpty;

  ParsedMedicine copyWith({
    String? name,
    String? dosage,
    String? frequency,
    String? duration,
    String? instructions,
    double? quantity,
    String? unit,
    double? confidence,
  }) {
    return ParsedMedicine(
      name: name ?? this.name,
      dosage: dosage ?? this.dosage,
      frequency: frequency ?? this.frequency,
      duration: duration ?? this.duration,
      instructions: instructions ?? this.instructions,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      confidence: confidence ?? this.confidence,
    );
  }
}
