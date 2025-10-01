import 'dart:convert';

import '../../../general/services/api_service.dart';
import '../data/treatment_model.dart';

class TreatmentRepository {
  Future<TreatmentListResponse> getTreatmentList() async {
    try {
      final response = await ApiService.getTreatmentList();
      final data = json.decode(response.body);
      return TreatmentListResponse.fromJson(data);
    } catch (e) {
      throw Exception('Failed to fetch treatment list: $e');
    }
  }
}
