import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_application_1/chapter_response_model.dart';
import 'package:flutter_application_1/my_multipart_request.dart';
import 'package:flutter_application_1/my_request.dart';
import 'package:path/path.dart' as p;
import 'package:image/image.dart' as img;
import 'package:logger/logger.dart';

class CreateChapterRequest extends MyMultipartRequest {
  static final Logger _log = Logger();
  final String token;
  final String chapterName;
  final String coverPath;
  final String theoryPath;
  final List<Map<String, dynamic>> exercises;

  CreateChapterRequest({
    required this.token,
    required this.chapterName,
    required this.coverPath,
    required this.theoryPath,
    required this.exercises,
  }) : super(
         baseUrl: 'https://gotlearning.vercel.app/api/v1',
         endPoint: 'chapter',
         method: HttpMethod.post,
         decoder: decodeChapterResponse,
       );

  // @override
  // Map<String, String> get headers => {
  //   // Do not set Content-Type manually; let Dio add boundary
  //   Headers.acceptHeader: Headers.jsonContentType,
  //   'Authorization': '$token',

  // };

  @override
  Future<FormData> generateFormData() async {
    final formMap = <String, dynamic>{
      // Compress to avoid oversized payloads
      'cover': await MultipartFile.fromFile(
        coverPath,
        filename: p.basename(coverPath),
      ),
      'theory': await MultipartFile.fromFile(
        theoryPath,
        filename: p.basename(theoryPath),
      ),
      'chapterName': chapterName,
      // Backend expects an array of objects; send JSON string under 'exercises'
      'exercises': jsonEncode(exercises),
    };

    if (kDebugMode) {
      _log.i('CreateChapterRequest -> building FormData');
      _log.i(
        'Fields: chapterName=$chapterName, exercises_count=${exercises.length}',
      );
      _log.i(
        'Files: cover=${p.basename(coverPath)}, theory=${p.basename(theoryPath)}',
      );
    }

    return FormData.fromMap(formMap);
  }

  Future<MultipartFile> _compressedMultipart(String path) async {
    try {
      final bytes = await File(path).readAsBytes();
      final decoded = img.decodeImage(bytes);
      if (decoded == null) {
        return MultipartFile.fromFile(path, filename: p.basename(path));
      }
      final resized = decoded.width > 1080
          ? img.copyResize(decoded, width: 1080)
          : decoded;
      final compressed = img.encodeJpg(resized, quality: 70);
      final filename = p.setExtension(p.basename(path), '.jpg');
      return MultipartFile.fromBytes(compressed, filename: filename);
    } catch (_) {
      return MultipartFile.fromFile(path, filename: p.basename(path));
    }
  }

  @override
  Object? get body => null;
}
