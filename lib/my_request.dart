import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

enum HttpMethod { get, post, put, delete }

abstract class MyRequest {
  final String baseUrl;
  final String endPoint;
  final HttpMethod method;
  final dynamic Function(dynamic data) decoder;

  MyRequest({
    required this.baseUrl,
    required this.endPoint,
    required this.method,
    required this.decoder,
  });

  Map<String, String> get headers => {
    'Authorization': 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY3ZTU0ODBjMGY2NTlkZDU3N2MzNGQ1NCIsImVtYWlsIjoiZW5na2h1a2FuQGdtYWlsLmNvbSIsInJvbGUiOiJVU0VSIiwiaWF0IjoxNzU2OTk4NjU0LCJleHAiOjE3NTk1OTA2NTR9.4wlOrLa7KhvaSkH_vvVtQqzVzWYi0c0OKVnnHcpQSi0',
    Headers.contentTypeHeader: Headers.jsonContentType,
    Headers.acceptHeader: Headers.jsonContentType,
  };

  String? get contentTypeHeader => headers[Headers.contentTypeHeader];

  Map<String, dynamic>? get queryParameters => null;

  ResponseType get responseType => ResponseType.json;

  String get completeUrl => '$baseUrl/$endPoint';

  CancelToken? get cancelToken => null;

  Map<String, dynamic>? get extra => null;

  Object? get body;
}
