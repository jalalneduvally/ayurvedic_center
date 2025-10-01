// Branch model
class Branch {
  final int id;
  final String name;
  final int patientsCount;
  final String location;
  final String phone;
  final String mail;
  final String address;
  final String gst;
  final bool isActive;

  Branch({
    required this.id,
    required this.name,
    required this.patientsCount,
    required this.location,
    required this.phone,
    required this.mail,
    required this.address,
    required this.gst,
    required this.isActive,
  });

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      id: json['id'] ?? 0,
      name: json['name']?.toString() ?? '',
      patientsCount: json['patients_count'] ?? 0,
      location: json['location']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      mail: json['mail']?.toString() ?? '',
      address: json['address']?.toString() ?? '',
      gst: json['gst']?.toString() ?? '',
      isActive: json['is_active'] ?? false,
    );
  }
}

// Treatment model
class Treatment {
  final int id;
  final int maleCount;
  final int femaleCount;
  final int patientId;
  final int treatmentId;
  final String treatmentName;

  Treatment({
    required this.id,
    required this.maleCount,
    required this.femaleCount,
    required this.patientId,
    required this.treatmentId,
    required this.treatmentName,
  });

  factory Treatment.fromJson(Map<String, dynamic> json) {
    return Treatment(
      id: json['id'] ?? 0,
      maleCount: int.tryParse(json['male']?.toString() ?? '0') ?? 0,
      femaleCount: int.tryParse(json['female']?.toString() ?? '0') ?? 0,
      patientId: json['patient'] ?? 0,
      treatmentId: json['treatment'] ?? 0,
      treatmentName: json['treatment_name']?.toString() ?? '',
    );
  }
}

// Patient model
class Patient {
  final int id;
  final String name;
  final String user;
  final String payment;
  final String phone;
  final String address;
  final double? price;
  final double totalAmount;
  final double discountAmount;
  final double advanceAmount;
  final double balanceAmount;
  final String dateAndTime;
  final bool isActive;
  final String createdAt;
  final String updatedAt;
  final List<Treatment> patientDetails;
  final Branch branch;

  Patient({
    required this.id,
    required this.name,
    required this.user,
    required this.payment,
    required this.phone,
    required this.address,
    this.price,
    required this.totalAmount,
    required this.discountAmount,
    required this.advanceAmount,
    required this.balanceAmount,
    required this.dateAndTime,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
    required this.patientDetails,
    required this.branch,
  });

  factory Patient.fromJson(Map<String, dynamic> json) {
    // Parse patient details
    final List<dynamic> patientDetailsList = json['patientdetails_set'] ?? [];
    final List<Treatment> treatments = patientDetailsList
        .map((detail) => Treatment.fromJson(detail))
        .toList();

    // Parse branch
    final Branch branch = Branch.fromJson(json['branch'] ?? {});

    return Patient(
      id: json['id'] ?? 0,
      name: json['name']?.toString() ?? '',
      user: json['user']?.toString() ?? '',
      payment: json['payment']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      address: json['address']?.toString() ?? '',
      price: json['price'] != null ? (json['price'] as num).toDouble() : null,
      totalAmount: (json['total_amount'] as num?)?.toDouble() ?? 0,
      discountAmount: (json['discount_amount'] as num?)?.toDouble() ?? 0,
      advanceAmount: (json['advance_amount'] as num?)?.toDouble() ?? 0,
      balanceAmount: (json['balance_amount'] as num?)?.toDouble() ?? 0,
      dateAndTime: json['date_nd_time']?.toString() ?? '',
      isActive: json['is_active'] ?? false,
      createdAt: json['created_at']?.toString() ?? '',
      updatedAt: json['updated_at']?.toString() ?? '',
      patientDetails: treatments,
      branch: branch,
    );
  }

  // Helper getters for backward compatibility
  String get executive => user;
  String get male => patientDetails.isNotEmpty
      ? patientDetails.first.maleCount.toString()
      : '0';
  String get female => patientDetails.isNotEmpty
      ? patientDetails.first.femaleCount.toString()
      : '0';
  String get branchName => branch.name;
  String get treatments =>
      patientDetails.map((t) => t.treatmentName).join(', ');
}

class PatientListResponse {
  final bool success;
  final String message;
  final List<Patient> patients;

  PatientListResponse({
    required this.success,
    required this.message,
    this.patients = const [],
  });

  factory PatientListResponse.fromJson(Map<String, dynamic> json) {
    final dynamic statusValue = json['success'] ?? json['status'];
    final bool isSuccess = statusValue is bool
        ? statusValue
        : statusValue is num
        ? statusValue != 0
        : statusValue is String
        ? statusValue.toLowerCase() == 'success' ||
              statusValue.toLowerCase() == 'true'
        : false;

    // Accept multiple possible list keys
    final dynamic rawList =
        json['patient'] ?? json['data'] ?? json['list'] ?? json['items'];
    final List<dynamic> list = rawList is List ? rawList : <dynamic>[];

    return PatientListResponse(
      success: isSuccess || list.isNotEmpty,
      message: (json['message'] ?? json['msg'] ?? '').toString(),
      patients: list
          .whereType<Map<String, dynamic>>()
          .map((e) => Patient.fromJson(e))
          .toList(),
    );
  }
}

class PatientUpdateRequest {
  final String name;
  final String user;
  final String payment;
  final String phone;
  final String address;
  final double? price;
  final double totalAmount;
  final double discountAmount;
  final double advanceAmount;
  final double balanceAmount;
  final String dateAndTime;
  final String id;
  final int branchId;
  final List<int> treatmentIds; // All treatment IDs
  final List<int> maleTreatmentIds; // Treatment IDs for male patients
  final List<int> femaleTreatmentIds; // Treatment IDs for female patients
  final int maleCount; // For PDF display
  final int femaleCount; // For PDF display

  PatientUpdateRequest({
    required this.name,
    required this.user,
    required this.payment,
    required this.phone,
    required this.address,
    this.price,
    required this.totalAmount,
    required this.discountAmount,
    required this.advanceAmount,
    required this.balanceAmount,
    required this.dateAndTime,
    this.id = '',
    required this.branchId,
    required this.treatmentIds,
    required this.maleTreatmentIds,
    required this.femaleTreatmentIds,
    required this.maleCount,
    required this.femaleCount,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'user': user,
      'payment': payment,
      'phone': phone,
      'address': address,
      if (price != null) 'price': price,
      'total_amount': totalAmount,
      'discount_amount': discountAmount,
      'advance_amount': advanceAmount,
      'balance_amount': balanceAmount,
      'date_nd_time': dateAndTime,
      'id': id,
      'branch': branchId,
      'treatments': treatmentIds.join(','), // Comma-separated list
      'male': maleTreatmentIds.join(','), // Comma-separated list
      'female': femaleTreatmentIds.join(','), // Comma-separated list
    };
  }

  // Helper getters for backward compatibility
  String get executive => user;
  String get male => maleCount.toString();
  String get female => femaleCount.toString();
  int get treatmentId => treatmentIds.isNotEmpty ? treatmentIds.first : 0;
}

class PatientUpdateResponse {
  final bool success;
  final String message;

  PatientUpdateResponse({required this.success, required this.message});

  factory PatientUpdateResponse.fromJson(Map<String, dynamic> json) {
    // Handle both 'success' and 'status' fields
    final dynamic statusValue = json['success'] ?? json['status'];
    final bool isSuccess = statusValue is bool
        ? statusValue
        : statusValue is num
        ? statusValue != 0
        : statusValue is String
        ? statusValue.toLowerCase() == 'success' ||
              statusValue.toLowerCase() == 'true'
        : false;

    return PatientUpdateResponse(
      success: isSuccess,
      message: json['message'] ?? '',
    );
  }
}
