import 'dart:convert';
import 'dart:io';
import 'package:flutter_application_1/my_multipart_request.dart';
import 'package:flutter_application_1/my_request.dart';
import 'package:fpdart/fpdart.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

typedef FutureEitherResponse<E, T> = Future<Either<E, Response<T>>>;

abstract class MyHttpClient<E, R extends MyRequest> {
  late final Dio client;
  late Object? body;

  // Pretty logger for requests/responses in debug builds
  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      errorMethodCount: 5,
      lineLength: 120,
      colors: true,
      printEmojis: true,
      printTime: false,
    ),
  );

  MyHttpClient({
    BaseOptions? baseOptions,
    List<Interceptor>? interceptors,
    HttpClient Function()? createHttpClient,
    bool Function(X509Certificate? certificate, String host, int port)?
    validateCertificate,
  }) {
    client = _setup(
      baseOptions,
      interceptors: interceptors,
      createHttpClient: createHttpClient,
      validateCertificate: validateCertificate,
    );
  }

  // InterceptorsWrapper(
  //       onRequest: (options, handler) {
  //         if (kDebugMode) {
  //           debugPrint(
  //             '--> ${options.method} ${options.uri}\nHeaders: ${options.headers}\nData: ${options.data}',
  //           );
  //         }
  //         return handler.next(options);
  //       },
  //       onResponse: (response, handler) {
  //         if (kDebugMode) {
  //           debugPrint(
  //             '<-- ${response.statusCode} ${response.requestOptions.uri}\nHeaders: ${response.headers}\nData: ${response.data}',
  //           );
  //         }
  //         return handler.next(response);
  //       },
  //       onError: (DioException e, handler) {
  //         if (kDebugMode) {
  //           debugPrint(
  //             '<-- Error -->\n${e.message}\n${e.response?.data ?? ''}',
  //           );
  //         }
  //         return handler.next(e);
  //       },
  //     );

  Dio _setup(
    BaseOptions? baseOptions, {
    List<Interceptor>? interceptors,
    HttpClient Function()? createHttpClient,
    bool Function(X509Certificate? certificate, String host, int port)?
    validateCertificate,
  }) {
    final dio = Dio(baseOptions);

    if (!kIsWeb) {
      (dio.httpClientAdapter as IOHttpClientAdapter)
        ..createHttpClient = createHttpClient
        ..validateCertificate = validateCertificate;
    }

    interceptors = [
      InterceptorsWrapper(
        onRequest: (options, handler) {
          if (kDebugMode) {
            final headers = _redactHeaders(options.headers);
            final data = _formatData(options.data);
            _logger.i(
              '--> ${options.method} ${options.uri}\nHeaders: $headers\nData:\n$data',
            );
          }
          return handler.next(options);
        },
        onResponse: (response, handler) {
          if (kDebugMode) {
            final data = _formatData(response.data);
            _logger.i(
              '<-- ${response.statusCode} ${response.requestOptions.uri}\nHeaders: ${response.headers}\nData:\n$data',
            );
          }
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          if (kDebugMode) {
            final data = _formatData(e.response?.data);
            _logger.e(
              '<-- Error ${e.requestOptions.uri}\n${e.message}\nData:\n$data',
            );
          }
          return handler.next(e);
        },
      ),
    ];

    dio.interceptors.addAll(interceptors ?? []);
    return dio;
  }

  // Now this is a proper class method, not a local function in constructor
  Future<Either<E, Response<T>>> request<T>(R request) async {

    final options = Options(
      headers: request.headers,
      //method: request.method.name, // ensure correct HTTP verb
      receiveDataWhenStatusError: true,
      contentType: request.contentTypeHeader,
      responseType: request.responseType,
      extra: request.extra,
    );


    // final options = Options(
    //   headers: {
    //     'Authorization': 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY3ZTU0ODBjMGY2NTlkZDU3N2MzNGQ1NCIsImVtYWlsIjoiZW5na2h1a2FuQGdtYWlsLmNvbSIsInJvbGUiOiJVU0VSIiwiaWF0IjoxNzU2OTk4NjU0LCJleHAiOjE3NTk1OTA2NTR9.4wlOrLa7KhvaSkH_vvVtQqzVzWYi0c0OKVnnHcpQSi0', // Add your token here
    //     'Accept': 'application/json',
    //   },
    //   //method: request.method.name,
    //   receiveDataWhenStatusError: true,
    //   contentType: 'multipart/form-data',
    //   responseType: request.responseType,
    //   extra: request.extra,
    // );

    // final options = Options(
    //   headers: {
    //     'Authorization':
    //         'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY3ZTU0ODBjMGY2NTlkZDU3N2MzNGQ1NCIsImVtYWlsIjoiZW5na2h1a2FuQGdtYWlsLmNvbSIsInJvbGUiOiJVU0VSIiwiaWF0IjoxNzU2OTk4NjU0LCJleHAiOjE3NTk1OTA2NTR9.4wlOrLa7KhvaSkH_vvVtQqzVzWYi0c0OKVnnHcpQSi0', // Add your token here
    //     // 'Accept': 'application/json',
    //   },
    //   contentType: 'multipart/form-data',
    // );

    try {
      switch (request) {
        case final MyMultipartRequest v:
          body = await v.generateFormData();
        default:
          body = request.body;
      }

      if (kDebugMode) {
        debugPrint("Body at abstract class: $body");
        if (body is FormData) {
          final formData = body as FormData;
          debugPrint("FormData fields at abstract class:");
          for (var entry in formData.fields) {
            debugPrint("  ${entry.key}: ${entry.value}");
          }
          debugPrint("FormData files at abstract class:");
          // Note: Accessing file details might be complex or require reading streams.
          for (var entry in formData.files) {
            debugPrint(
              "  ${entry.key}: ${entry.value.filename}, length: ${entry.value.length}, contentType: ${entry.value.contentType}",
            );
          }
        } else {
          debugPrint("Body is not FormData, details: ${body.toString()}");
        }
        debugPrint("Options at abstract class:");
        debugPrint("  Method: ${options.method}");
        debugPrint("  Headers: ${options.headers}");
        debugPrint("  Send Timeout: ${options.sendTimeout}");
        debugPrint("  Receive Timeout: ${options.receiveTimeout}");
        debugPrint("  Content Type: ${options.contentType}");
        debugPrint("  Response Type: ${options.responseType}");
        debugPrint("  Validate Status: ${options.validateStatus}");
        debugPrint(
          "  Receive Data When Status Error: ${options.receiveDataWhenStatusError}",
        );
        debugPrint("  Extra: ${options.extra}");
        debugPrint("  Follow Redirects: ${options.followRedirects}");
        debugPrint("  Max Redirects: ${options.maxRedirects}");
        debugPrint("  Request Encoder: ${options.requestEncoder}");
        debugPrint("  Response Decoder: ${options.responseDecoder}");
        debugPrint("  ListFormat: ${options.listFormat}");
      }

      if (kDebugMode) {
        debugPrint("client.request details upper:");
        debugPrint("  URL upper: ${request.completeUrl}");
        debugPrint("  Method upper: ${options.method}");
        debugPrint(
          "  Data upper: ${request.method == HttpMethod.get ? null : body}",
        );
        debugPrint("  Query Parameters upper: ${request.queryParameters}");
        debugPrint("  Options Headers upper: ${options.headers}");
        debugPrint("  Options ContentType upper: ${options.contentType}");
        debugPrint("  Options ResponseType upper: ${options.responseType}");
        debugPrint("  Options Extra upper: ${options.extra}");
        debugPrint(
          "  Options ReceiveDataWhenStatusError upper: ${options.receiveDataWhenStatusError}",
        );

        // Add any other options fields you are interested in
      }

      final response = await client.request(
        request.completeUrl,
        // Avoid accessing body for GET to prevent unintended errors
        data: request.method == HttpMethod.get ? null : body,
        options: options,
        queryParameters: request.queryParameters,
      );

      if (kDebugMode) {
        debugPrint("client.request details:");
        debugPrint("  URL: ${request.completeUrl}");
        debugPrint("  Method: ${options.method}");
        debugPrint("  Data: ${request.method == HttpMethod.get ? null : body}");
        debugPrint("  Query Parameters: ${request.queryParameters}");
        debugPrint("  Options Headers: ${options.headers}");
        debugPrint("  Options ContentType: ${options.contentType}");
        debugPrint("  Options ResponseType: ${options.responseType}");
        debugPrint("  Options Extra: ${options.extra}");
        debugPrint(
          "  Options ReceiveDataWhenStatusError: ${options.receiveDataWhenStatusError}",
        );

        // Add any other options fields you are interested in
      }

      if (kDebugMode) {
        debugPrint("Response At MyHttpClient: $response");
      }

      final decoder = request.decoder;
      final data = decoder(response.data) as T;
      //final data = await compute(decoder, response.data) as T;

      final response1 = Response<T>(
        data: data,
        headers: response.headers,
        isRedirect: response.isRedirect,
        requestOptions: response.requestOptions,
        redirects: response.redirects,
        statusCode: response.statusCode,
        statusMessage: response.statusMessage,
        extra: response.extra,
      );

      return Right(response1);
    } on DioException catch (e, st) {
      return Left(manageDioException(e, st, request));
    } on Exception catch (e, st) {
      return Left(manageException(e, st, request));
    } catch (e, st) {
      return Left(manageErroe(e, st, request));
    }
  }

  E manageDioException(DioException e, StackTrace st, MyRequest request);
  E manageException(Exception e, StackTrace st, MyRequest request);
  E manageErroe(Object e, StackTrace st, MyRequest request);
}

Map<String, dynamic> _redactHeaders(Map<String, dynamic> headers) {
  const sensitive = {'authorization', 'cookie', 'set-cookie'};
  return headers.map((key, value) {
    final k = key.toString();
    return MapEntry(k, sensitive.contains(k.toLowerCase()) ? '***' : value);
  });
}

String _formatData(dynamic data) {
  if (data == null) return '';

  // Pretty print multipart content without consuming streams
  if (data is FormData) {
    final fields = data.fields.map((e) => '  ${e.key}: ${e.value}').join('\n');
    final files = data.files
        .map((e) {
          final f = e.value;
          final ct = f.contentType;
          final ctStr = ct != null ? ', contentType=$ct' : '';
          return '  ${e.key}: filename=${f.filename}, length=${f.length}$ctStr';
        })
        .join('\n');
    return 'FormData\nfields:\n$fields\nfiles:\n$files';
  }

  // Pretty print JSON-like structures
  if (data is Map || data is List) {
    try {
      return const JsonEncoder.withIndent('  ').convert(data);
    } catch (_) {
      return data.toString();
    }
  }

  return data.toString();
}
