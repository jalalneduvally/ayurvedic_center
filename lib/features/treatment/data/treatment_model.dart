class Treatment {
  final String id;
  final String name;

  Treatment({required this.id, required this.name});

  factory Treatment.fromJson(Map<String, dynamic> json) {
    return Treatment(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
    );
  }
}

class TreatmentListResponse {
  final bool success;
  final String message;
  final List<Treatment> treatments;

  TreatmentListResponse({
    required this.success,
    required this.message,
    this.treatments = const [],
  });

  factory TreatmentListResponse.fromJson(Map<String, dynamic> json) {
    final bool ok =
        (json['success'] is bool && json['success'] == true) ||
        (json['status'] is bool && json['status'] == true) ||
        (json['status'] is String &&
            (json['status'].toString().toLowerCase() == 'true' ||
                json['status'].toString().toLowerCase() == 'success')) ||
        (json['status'] is num && (json['status'] as num) != 0);

    final List<dynamic> list = (json['treatments'] is List)
        ? (json['treatments'] as List)
        : <dynamic>[];

    return TreatmentListResponse(
      success: ok || list.isNotEmpty,
      message: (json['message'] ?? json['msg'] ?? '').toString(),
      treatments: list
          .whereType<Map<String, dynamic>>()
          .map((e) => Treatment.fromJson(e))
          .toList(),
    );
  }
}
