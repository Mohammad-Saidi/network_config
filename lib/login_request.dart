import 'package:flutter_application_1/my_request.dart';
import 'package:flutter_application_1/login_request_response_model.dart';

// Flexible decoder that extracts a token string from various common shapes
String decodeToken(dynamic data) {
  if (data is Map) {
    final m = data;
    final tokenCandidates = [
      m['token'],
      m['access_token'],
      (m['data'] is Map) ? (m['data'] as Map)['token'] : null,
      (m['result'] is Map) ? (m['result'] as Map)['token'] : null,
    ];
    for (final v in tokenCandidates) {
      if (v is String && v.isNotEmpty) return v;
    }
  }
  throw FormatException('Token not found in response');
}

class LoginRequest extends MyRequest {
  final String email;
  final String password;

  LoginRequest({required this.email, required this.password})
    : super(
        baseUrl: 'https://gotlearning.vercel.app/api/v1',
        endPoint: 'auth/login',
        method: HttpMethod.post,
        decoder: decodeLoginResponse,
      );

  @override
  Map<String, dynamic> get body => {'email': email, 'password': password};
}
