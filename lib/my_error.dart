import 'package:dio/dio.dart';

/// Base error type for the HTTP client.
///
/// Keep variants small and focused. Each variant extends [MyError]
/// and can carry extra context when useful.
sealed class MyError implements Exception {
  final String message;
  const MyError(this.message);

  @override
  String toString() => '${runtimeType.toString()}: $message';
}

/// Operation was canceled via [CancelToken].
class CanceledOperation extends MyError {
  const CanceledOperation({required String message}) : super(message);
}

/// Wraps a [DioException] and exposes status code and response info when present.
class ApiNotSuccessful extends MyError {
  final DioException dioException;

  ApiNotSuccessful({required this.dioException})
      : super(_messageFromDioException(dioException));

  int? get statusCode => dioException.response?.statusCode;
  dynamic get data => dioException.response?.data;

  static String _messageFromDioException(DioException e) {
    final sc = e.response?.statusCode;
    final reason = e.response?.statusMessage;
    final method = e.requestOptions.method;
    final path = e.requestOptions.uri;
    final base = 'HTTP $method $path${sc != null ? ' -> $sc' : ''}';
    if (reason != null && reason.isNotEmpty) return '$base ($reason)';
    return base;
  }

  @override
  String toString() {
    final data = dioException.response?.data;
    return '${super.toString()} | data: ${data is String ? data : (data != null ? data.toString() : '')}';
  }
}

/// A generic wrapper for unexpected exceptions.
class ExceptionMessage extends MyError {
  final Object exception;
  final StackTrace stackTrace;

  ExceptionMessage({
    required this.exception,
    required this.stackTrace,
    String? message,
  }) : super(message ?? exception.toString());
}
