import 'dart:developer';

import 'package:flutter/material.dart';

import '../../data/patient_model.dart';
import '../../repo/patient_repository.dart';

class PatientProvider with ChangeNotifier {
  final PatientRepository _repository = PatientRepository();

  bool _isLoading = false;
  String? _errorMessage;
  List<Patient> _patients = [];
  List<Patient> _filteredPatients = [];
  String _searchQuery = '';
  DateTime? _selectedDate;
  bool _isAscending = true;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<Patient> get patients => _getFilteredAndSortedPatients();
  String get searchQuery => _searchQuery;
  DateTime? get selectedDate => _selectedDate;
  bool get isAscending => _isAscending;

  Future<void> loadPatients() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.getPatientList();

      if (response.success) {
        _patients = response.patients;
        _isLoading = false;
        notifyListeners();
      } else {
        _errorMessage = response.message;
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> registerPatient(PatientUpdateRequest request) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.updatePatient(request);

      if (response.success) {
        log('Patient registered successfully 000000000');
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        log('Patient registered failed 000000000');
        _errorMessage = response.message;
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void searchPatients(String query) {
    _searchQuery = query.toLowerCase().trim();
    _applyFilters();
  }

  void _applyFilters() {
    _filteredPatients = _patients.where((patient) {
      // Text search filter
      bool matchesSearch =
          _searchQuery.isEmpty ||
          patient.name.toLowerCase().contains(_searchQuery) ||
          patient.phone.toLowerCase().contains(_searchQuery) ||
          patient.address.toLowerCase().contains(_searchQuery);

      // Date filter
      bool matchesDate = true;
      if (_selectedDate != null) {
        try {
          DateTime patientDate = DateTime.parse(patient.createdAt);
          DateTime selectedDate = _selectedDate!;

          // Compare only the date part (year, month, day)
          DateTime patientDateOnly = DateTime(
            patientDate.year,
            patientDate.month,
            patientDate.day,
          );
          DateTime selectedDateOnly = DateTime(
            selectedDate.year,
            selectedDate.month,
            selectedDate.day,
          );

          matchesDate = patientDateOnly.isAtSameMomentAs(selectedDateOnly);
        } catch (e) {
          matchesDate = true; // If date parsing fails, include the patient
        }
      }

      return matchesSearch && matchesDate;
    }).toList();

    notifyListeners();
  }

  void clearSearch() {
    _searchQuery = '';
    _applyFilters();
  }

  void setDateFilter(DateTime? selectedDate) {
    _selectedDate = selectedDate;
    _applyFilters();
  }

  void clearDateFilter() {
    _selectedDate = null;
    _applyFilters();
  }

  void clearAllFilters() {
    _searchQuery = '';
    _selectedDate = null;
    _applyFilters();
  }

  List<Patient> _getFilteredAndSortedPatients() {
    List<Patient> result = _filteredPatients.isEmpty
        ? _patients
        : _filteredPatients;

    // Sort by date (createdAt)
    result.sort((a, b) {
      try {
        DateTime dateA = DateTime.parse(a.createdAt);
        DateTime dateB = DateTime.parse(b.createdAt);
        return _isAscending ? dateA.compareTo(dateB) : dateB.compareTo(dateA);
      } catch (e) {
        return 0;
      }
    });

    return result;
  }

  void toggleSortOrder() {
    _isAscending = !_isAscending;
    notifyListeners();
  }
}
