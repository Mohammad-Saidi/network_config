import 'package:flutter/material.dart';

import 'package:dio/dio.dart';
import 'package:flutter_application_1/my_error.dart';
import 'package:flutter_application_1/my_http_client.dart';
import 'package:flutter_application_1/my_request.dart';

class MyHttpClientImpl extends MyHttpClient<MyError, MyRequest> {
  @override
  MyError manageDioException(DioException e, StackTrace st, MyRequest request) {
    if (e.type == DioExceptionType.cancel) {
      return CanceledOperation(
        message: 'Operation canceled using token => ${request.cancelToken}',
      );
    }

    return ApiNotSuccessful(dioException: e);
  }

  @override
  MyError manageException(
    Exception e,
    StackTrace stacktrace,
    MyRequest request,
  ) {
    return ExceptionMessage(exception: e, stackTrace: stacktrace);
  }

  @override
  MyError manageErroe(Object e, StackTrace stacktrace, MyRequest request) {
    return ExceptionMessage(exception: e, stackTrace: stacktrace);
  }
}
