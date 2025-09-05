import 'package:flutter_application_1/my_request.dart';
import 'emoji_model.dart';

class GetPostRequest extends MyRequest {
  final int id;

  GetPostRequest({required this.id})
      : super(
          baseUrl: 'https://jsonplaceholder.typicode.com',
          endPoint: 'posts/$id',
          method: HttpMethod.get,
          decoder: decodeEmoji,
        );

  @override
  Object? get body => null;
}

