class LoginRequest {
  final String username;
  final String password;

  LoginRequest({required this.username, required this.password});

  Map<String, dynamic> toJson() {
    return {'username': username, 'password': password};
  }
}

class LoginResponse {
  final bool success;
  final String message;
  final String? token;

  LoginResponse({required this.success, required this.message, this.token});

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    final dynamic statusValue = json['success'] ?? json['status'];
    final bool isSuccess = statusValue is bool
        ? statusValue
        : statusValue is num
        ? statusValue != 0
        : statusValue is String
        ? statusValue.toLowerCase() == 'success' ||
              statusValue.toLowerCase() == 'true'
        : false;

    final String? extractedToken = (json['token'] ?? json['access_token'])
        ?.toString();

    return LoginResponse(
      success:
          isSuccess || (extractedToken != null && extractedToken.isNotEmpty),
      message: (json['message'] ?? json['msg'] ?? '').toString(),
      token:
          extractedToken ??
          (json['data'] is Map ? json['data']['token']?.toString() : null),
    );
  }
}
