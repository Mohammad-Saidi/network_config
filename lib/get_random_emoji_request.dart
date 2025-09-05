import 'package:flutter/material.dart';
import 'package:flutter_application_1/my_request.dart';

import 'emoji_model.dart';

class GetRandomEmojiRequest extends MyRequest {
  GetRandomEmojiRequest()
    : super(
        baseUrl: 'https://jsonplaceholder.typicode.com',
        endPoint: 'posts',
        method: HttpMethod.get,
        decoder: decodeEmojiList,
      );

  @override
  Object? get body => null;
}
