import 'dart:convert';

import '../../../general/services/api_service.dart';
import '../data/login_model.dart';

class LoginRepository {
  Future<LoginResponse> login(String username, String password) async {
    try {
      final response = await ApiService.login(username, password);
      final data = json.decode(response.body);
      return LoginResponse.fromJson(data);
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }
}
