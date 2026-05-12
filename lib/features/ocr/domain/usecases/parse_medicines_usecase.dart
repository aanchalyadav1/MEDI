import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/ocr/domain/entities/parsed_medicine.dart';
import 'package:medipulse_ai/features/ocr/domain/repositories/ocr_repository.dart';

class ParseMedicinesUseCase {

  ParseMedicinesUseCase(this.repository);
  final OcrRepository repository;

  Future<Either<ApiException, List<ParsedMedicine>>> call(String extractedText) {
    return repository.parseMedicines(extractedText);
  }
}
