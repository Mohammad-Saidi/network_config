class LoginResponse {
  final bool success;
  final String message;
  final LoginData data;

  LoginResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
        success: json['success'] as bool? ?? false,
        message: json['message'] as String? ?? '',
        data: LoginData.fromJson(json['data'] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'success': success,
        'message': message,
        'data': data.toJson(),
      };
}

class LoginData {
  final String role;
  final String token;

  LoginData({
    required this.role,
    required this.token,
  });

  factory LoginData.fromJson(Map<String, dynamic> json) => LoginData(
        role: json['role'] as String? ?? '',
        token: json['token'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
        'role': role,
        'token': token,
      };
}

// Decoder function suitable for MyHttpClient
LoginResponse decodeLoginResponse(dynamic data) =>
    LoginResponse.fromJson(data as Map<String, dynamic>);

