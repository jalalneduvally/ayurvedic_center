import 'dart:convert';
import 'dart:developer';

import '../../../general/services/api_service.dart';
import '../data/patient_model.dart';

class PatientRepository {
  Future<PatientListResponse> getPatientList() async {
    try {
      final response = await ApiService.getPatientList();
      final data = json.decode(response.body);
      return PatientListResponse.fromJson(data);
    } catch (e) {
      log('Failed to fetch patient list: $e');
      throw Exception('Failed to fetch patient list: $e');
    }
  }

  Future<PatientUpdateResponse> updatePatient(
    PatientUpdateRequest request,
  ) async {
    try {
      final response = await ApiService.updatePatient(request.toJson());
      final data = json.decode(response.body);
      return PatientUpdateResponse.fromJson(data);
    } catch (e) {
      throw Exception('Failed to update patient: $e');
    }
  }
}
