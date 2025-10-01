import 'dart:developer';

import 'package:flutter/material.dart';

import '../../data/treatment_model.dart';
import '../../repo/treatment_repository.dart';

class TreatmentProvider with ChangeNotifier {
  final TreatmentRepository _repository = TreatmentRepository();

  bool _isLoading = false;
  String? _errorMessage;
  List<Treatment> _treatments = [];

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<Treatment> get treatments => _treatments;

  Future<void> loadTreatments() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.getTreatmentList();

      if (response.success) {
        _treatments = response.treatments;
        _isLoading = false;
        notifyListeners();
      } else {
        _errorMessage = response.message;
        log('Error Msg TREA :${response.message}');
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      _errorMessage = e.toString();
      log('Error Msg TREA 2:${e.toString()}');
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
