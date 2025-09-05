class CommentDto {
  final int postId;
  final int id;
  final String name;
  final String email;
  final String body;

  CommentDto({
    required this.postId,
    required this.id,
    required this.name,
    required this.email,
    required this.body,
  });

  factory CommentDto.fromJson(Map<String, dynamic> json) => CommentDto(
        postId: (json['postId'] as num).toInt(),
        id: (json['id'] as num).toInt(),
        name: json['name'] as String? ?? '',
        email: json['email'] as String? ?? '',
        body: json['body'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
        'postId': postId,
        'id': id,
        'name': name,
        'email': email,
        'body': body,
      };
}

// Top-level decoder compatible with MyHttpClient's decoder usage
List<CommentDto> decodeCommentList(dynamic data) {
  final list = data as List<dynamic>;
  return list
      .map((e) => CommentDto.fromJson(e as Map<String, dynamic>))
      .toList();
}

