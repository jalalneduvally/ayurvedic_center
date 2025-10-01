import 'dart:developer';

import 'package:flutter/material.dart';

import '../../data/branch_model.dart';
import '../../repo/branch_repository.dart';

class BranchProvider with ChangeNotifier {
  final BranchRepository _repository = BranchRepository();

  bool _isLoading = false;
  String? _errorMessage;
  List<Branch> _branches = [];

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<Branch> get branches => _branches;

  Future<void> loadBranches() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.getBranchList();

      if (response.success) {
        _branches = response.branches;
        _isLoading = false;
        notifyListeners();
      } else {
        _errorMessage = response.message;
        log('Error Msg Branch 1 :${response.message}');
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      _errorMessage = e.toString();
      log('Error Msg Branch 2 :${e.toString()}');
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
