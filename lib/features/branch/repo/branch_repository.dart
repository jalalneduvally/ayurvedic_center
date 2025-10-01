import 'dart:convert';

import '../../../general/services/api_service.dart';
import '../data/branch_model.dart';

class BranchRepository {
  Future<BranchListResponse> getBranchList() async {
    try {
      final response = await ApiService.getBranchList();
      final data = json.decode(response.body);
      return BranchListResponse.fromJson(data);
    } catch (e) {
      throw Exception('Failed to fetch branch list: $e');
    }
  }
}
