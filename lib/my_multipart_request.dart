import 'package:dio/dio.dart';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/my_request.dart';

abstract class MyMultipartRequest extends MyRequest {
  MyMultipartRequest({
    required super.baseUrl,
    required super.endPoint,
    required super.method,
    required super.decoder,
  });

  // Default headers with content type "multipart/form-data"
  // @override
  // Map<String, String> get headers => {
  //   Headers.contentTypeHeader: Headers.multipartFormDataContentType,
  //   Headers.acceptHeader: Headers.jsonContentType,

  // };

  // @override
  // Map<String, String> get headers => {
  //   'Authorization': 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY3ZTU0ODBjMGY2NTlkZDU3N2MzNGQ1NCIsImVtYWlsIjoiZW5na2h1a2FuQGdtYWlsLmNvbSIsInJvbGUiOiJVU0VSIiwiaWF0IjoxNzU2OTk4NjU0LCJleHAiOjE3NTk1OTA2NTR9.4wlOrLa7KhvaSkH_vvVtQqzVzWYi0c0OKVnnHcpQSi0', // Add your token here
  //   'Accept': 'application/json',
  // };

  @override
  // TODO: implement contentTypeHeader
  String? get contentTypeHeader => 'multipart/form-data';







  /// Defines how generate the [FormData] object of the request.
  Future<FormData> generateFormData();

  @override
  Map<String, dynamic>? get extra => {'is_multipart': true};
}
