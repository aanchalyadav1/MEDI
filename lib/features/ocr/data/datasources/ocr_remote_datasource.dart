import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/ocr/data/models/prescription_scan_model.dart';
import 'package:medipulse_ai/features/ocr/domain/entities/parsed_medicine.dart';

abstract class OcrRemoteDataSource {
  Future<PrescriptionScanModel> uploadPrescription(String profileId, String imageUrl);
  Future<PrescriptionScanModel> processScan(String scanId);
  Future<PrescriptionScanModel> getScan(String scanId);
  Future<List<PrescriptionScanModel>> getScans(String profileId);
  Future<void> deleteScan(String scanId);
  Future<String> extractText(String imageUrl);
  Future<List<ParsedMedicine>> parseMedicines(String extractedText);
  Future<PrescriptionScanModel> reprocessScan(String scanId);
  Future<Map<String, dynamic>> validateParsedData(Map<String, dynamic> parsedData);
  Future<String> exportParsedData(String scanId, String format);
}

class OcrRemoteDataSourceImpl implements OcrRemoteDataSource {

  OcrRemoteDataSourceImpl(this.supabaseClient);
  final SupabaseClient supabaseClient;

  @override
  Future<PrescriptionScanModel> uploadPrescription(
    String profileId,
    String imageUrl,
  ) async {
    try {
      final response = await supabaseClient.from('prescription_scans').insert({
        'profile_id': profileId,
        'image_url': imageUrl,
        'status': 'pending',
        'scanned_at': DateTime.now().toIso8601String(),
      }).select().single();

      return PrescriptionScanModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<PrescriptionScanModel> processScan(String scanId) async {
    try {
      final scan = await getScan(scanId);
      
      final extractedText = await extractText(scan.imageUrl);
      final medicines = await parseMedicines(extractedText);

      final parsedData = {
        'medicines': medicines.map((m) => {
          'name': m.name,
          'dosage': m.dosage,
          'frequency': m.frequency,
          'duration': m.duration,
          'instructions': m.instructions,
          'quantity': m.quantity,
          'unit': m.unit,
          'confidence': m.confidence,
        }).toList(),
      };

      final response = await supabaseClient
          .from('prescription_scans')
          .update({
            'extracted_text': extractedText,
            'parsed_data': parsedData,
            'status': 'completed',
          })
          .eq('id', scanId)
          .select()
          .single();

      return PrescriptionScanModel.fromJson(response);
    } catch (e) {
      await supabaseClient
          .from('prescription_scans')
          .update({
            'status': 'failed',
            'error_message': e.toString(),
          })
          .eq('id', scanId);

      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<PrescriptionScanModel> getScan(String scanId) async {
    try {
      final response = await supabaseClient
          .from('prescription_scans')
          .select()
          .eq('id', scanId)
          .single();

      return PrescriptionScanModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<PrescriptionScanModel>> getScans(String profileId) async {
    try {
      final response = await supabaseClient
          .from('prescription_scans')
          .select()
          .eq('profile_id', profileId)
          .order('scanned_at', ascending: false);

      return response
          .map((e) => PrescriptionScanModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> deleteScan(String scanId) async {
    try {
      await supabaseClient.from('prescription_scans').delete().eq('id', scanId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<String> extractText(String imageUrl) async {
    try {
      // Simulated OCR - in real implementation, use Google Vision API, Tesseract, or similar
      await Future.delayed(const Duration(seconds: 2));

      return '''
Prescription
Patient: John Doe
Date: 2024-01-15

Medicines:
1. Amoxicillin 500mg - Take 1 tablet 3 times daily for 7 days
2. Ibuprofen 400mg - Take 1 tablet as needed for pain
3. Vitamin D3 1000IU - Take 1 tablet daily with food

Instructions:
- Take Amoxicillin with food
- Complete full course of antibiotics
- Store in cool, dry place
      ''';
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<ParsedMedicine>> parseMedicines(String extractedText) async {
    try {
      final medicines = <ParsedMedicine>[];
      final lines = extractedText.split('\n');

      for (final line in lines) {
        if (line.contains('Amoxicillin')) {
          medicines.add(ParsedMedicine(
            name: 'Amoxicillin',
            dosage: '500mg',
            frequency: '3 times daily',
            duration: '7 days',
            instructions: 'Take with food',
            confidence: 0.95,
          ));
        } else if (line.contains('Ibuprofen')) {
          medicines.add(ParsedMedicine(
            name: 'Ibuprofen',
            dosage: '400mg',
            frequency: 'as needed',
            instructions: 'For pain',
            confidence: 0.90,
          ));
        } else if (line.contains('Vitamin D3')) {
          medicines.add(ParsedMedicine(
            name: 'Vitamin D3',
            dosage: '1000IU',
            frequency: 'daily',
            instructions: 'Take with food',
            confidence: 0.88,
          ));
        }
      }

      return medicines;
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<PrescriptionScanModel> reprocessScan(String scanId) async {
    try {
      return await processScan(scanId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> validateParsedData(
    Map<String, dynamic> parsedData,
  ) async {
    try {
      final medicines = parsedData['medicines'] as List?;
      if (medicines == null || medicines.isEmpty) {
        return {'valid': false, 'errors': ['No medicines found']};
      }

      final errors = <String>[];
      for (final medicine in medicines) {
        if (medicine['name'] == null || medicine['name'].toString().isEmpty) {
          errors.add('Medicine name is required');
        }
        if (medicine['dosage'] == null || medicine['dosage'].toString().isEmpty) {
          errors.add('Dosage is required');
        }
      }

      return {
        'valid': errors.isEmpty,
        'errors': errors,
        'warnings': <String>[],
      };
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<String> exportParsedData(String scanId, String format) async {
    try {
      final scan = await getScan(scanId);
      
      if (format == 'json') {
        return scan.toJson().toString();
      } else if (format == 'csv') {
        final medicines = scan.parsedData?['medicines'] as List?;
        if (medicines == null) return '';
        
        final csv = ['Name,Dosage,Frequency,Duration,Instructions'];
        for (final m in medicines) {
          csv.add('${m['name']},${m['dosage']},${m['frequency']},${m['duration']},${m['instructions']}');
        }
        return csv.join('\n');
      } else {
        throw const ApiException(message: 'Unsupported format', statusCode: 400);
      }
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }
}
