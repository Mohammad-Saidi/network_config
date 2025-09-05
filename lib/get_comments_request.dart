import 'package:flutter_application_1/my_request.dart';
import 'comment_model.dart';

class GetCommentsRequest extends MyRequest {
  final int postId;

  GetCommentsRequest({required this.postId})
      : super(
          baseUrl: 'https://jsonplaceholder.typicode.com',
          endPoint: 'comments',
          method: HttpMethod.get,
          decoder: decodeCommentList,
        );

  @override
  Map<String, dynamic> get queryParameters => {'postId': postId};

  @override
  Object? get body => null;
}

