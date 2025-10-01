import 'dart:developer';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String baseUrl = 'https://flutter-amr.noviindus.in/api/';

  static Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  static Future<Map<String, String>> _getHeaders() async {
    final token = await _getToken();
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  static Future<Map<String, String>> _getFormHeaders() async {
    final token = await _getToken();
    return {if (token != null) 'Authorization': 'Bearer $token'};
  }

  static Future<http.Response> _handleResponse(http.Response response) async {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return response;
    } else {
      throw HttpException(
        'Request failed with status: ${response.statusCode}',
        uri: response.request?.url,
      );
    }
  }

  // Login API
  static Future<http.Response> login(String username, String password) async {
    final url = Uri.parse('${baseUrl}Login');

    final request = http.MultipartRequest('POST', url);
    request.fields['username'] = username;
    request.fields['password'] = password;

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    return _handleResponse(response);
  }

  // Patient List API
  static Future<http.Response> getPatientList() async {
    final url = Uri.parse('${baseUrl}PatientList');
    final headers = await _getHeaders();

    final response = await http.get(url, headers: headers);
    return _handleResponse(response);
  }

  // Patient Update/Register API
  static Future<http.Response> updatePatient(
    Map<String, dynamic> patientData,
  ) async {
    final url = Uri.parse('${baseUrl}PatientUpdate');
    final formHeaders = await _getFormHeaders();

    log('Sending patient data: $patientData');
    log('Form headers: $formHeaders');

    final request = http.MultipartRequest('POST', url);
    request.headers.addAll(formHeaders);

    // Add required fields
    request.fields['name'] = patientData['name']?.toString() ?? '';
    request.fields['excecutive'] = patientData['user']?.toString() ?? '';
    request.fields['payment'] = patientData['payment']?.toString() ?? '';
    request.fields['phone'] = patientData['phone']?.toString() ?? '';
    request.fields['address'] = patientData['address']?.toString() ?? '';

    // Convert amounts to integers (Django backend expects IntegerField, not DecimalField)
    final totalAmount = (patientData['total_amount'] ?? 0).toDouble().toInt();
    final discountAmount = (patientData['discount_amount'] ?? 0)
        .toDouble()
        .toInt();
    final advanceAmount = (patientData['advance_amount'] ?? 0)
        .toDouble()
        .toInt();
    final balanceAmount = (patientData['balance_amount'] ?? 0)
        .toDouble()
        .toInt();

    request.fields['total_amount'] = totalAmount.toString();
    request.fields['discount_amount'] = discountAmount.toString();
    request.fields['advance_amount'] = advanceAmount.toString();
    request.fields['balance_amount'] = balanceAmount.toString();

    request.fields['date_nd_time'] =
        patientData['date_nd_time']?.toString() ?? '';
    request.fields['id'] = '';
    request.fields['branch'] = patientData['branch']?.toString() ?? '';

    // Add treatment lists - always required by API
    final treatments = patientData['treatments']?.toString() ?? '';
    final male = patientData['male']?.toString() ?? '';
    final female = patientData['female']?.toString() ?? '';

    request.fields['treatments'] = treatments;
    request.fields['male'] = male;
    request.fields['female'] = female;

    log('Treatments: $treatments');
    log('Male treatments: $male');
    log('Female treatments: $female');

    // Log all fields
    log('Fields being sent:');
    request.fields.forEach((key, value) {
      log('  $key = $value');
    });

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    log('Response status: ${response.statusCode}');
    log('Response reason: ${response.reasonPhrase}');
    log('Response body: ${response.body}');
    log('Response headers: ${response.headers}');

    return _handleResponse(response);
  }

  // Branch List API
  static Future<http.Response> getBranchList() async {
    final url = Uri.parse('${baseUrl}BranchList');
    final headers = await _getHeaders();

    final response = await http.get(url, headers: headers);

    return _handleResponse(response);
  }

  // Treatment List API
  static Future<http.Response> getTreatmentList() async {
    final url = Uri.parse('${baseUrl}TreatmentList');
    final headers = await _getHeaders();

    final response = await http.get(url, headers: headers);
    // log('response : ${response.body}');
    return _handleResponse(response);
  }
}
