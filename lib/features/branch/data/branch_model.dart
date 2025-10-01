class Branch {
  final String id;
  final String name;

  Branch({required this.id, required this.name});

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
    );
  }
}

class BranchListResponse {
  final bool success;
  final String message;
  final List<Branch> branches;

  BranchListResponse({
    required this.success,
    required this.message,
    this.branches = const [],
  });

  factory BranchListResponse.fromJson(Map<String, dynamic> json) {
    final bool ok =
        (json['success'] is bool && json['success'] == true) ||
        (json['status'] is bool && json['status'] == true) ||
        (json['status'] is String &&
            (json['status'].toString().toLowerCase() == 'true' ||
                json['status'].toString().toLowerCase() == 'success')) ||
        (json['status'] is num && (json['status'] as num) != 0);

    final List<dynamic> list = (json['branches'] is List)
        ? (json['branches'] as List)
        : <dynamic>[];

    return BranchListResponse(
      success: ok || list.isNotEmpty,
      message: (json['message'] ?? json['msg'] ?? '').toString(),
      branches: list
          .whereType<Map<String, dynamic>>()
          .map((e) => Branch.fromJson(e))
          .toList(),
    );
  }
}
