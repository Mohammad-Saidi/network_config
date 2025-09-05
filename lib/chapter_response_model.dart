class ChapterResponse {
  final bool success;
  final String message;
  final ChapterData data;

  ChapterResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ChapterResponse.fromJson(Map<String, dynamic> json) => ChapterResponse(
        success: json['success'] as bool? ?? false,
        message: json['message'] as String? ?? '',
        data: ChapterData.fromJson(json['data'] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'success': success,
        'message': message,
        'data': data.toJson(),
      };
}

class ChapterData {
  final String id;
  final String chapterName;
  final String coverImage;
  final String theory;
  final String createdAt;
  final List<dynamic> exercises;

  ChapterData({
    required this.id,
    required this.chapterName,
    required this.coverImage,
    required this.theory,
    required this.createdAt,
    required this.exercises,
  });

  factory ChapterData.fromJson(Map<String, dynamic> json) => ChapterData(
        id: json['id'] as String? ?? '',
        chapterName: json['chapterName'] as String? ?? '',
        coverImage: json['coverImage'] as String? ?? '',
        theory: json['theory'] as String? ?? '',
        createdAt: json['createdAt'] as String? ?? '',
        exercises: (json['exercises'] as List?)?.toList() ?? const [],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'chapterName': chapterName,
        'coverImage': coverImage,
        'theory': theory,
        'createdAt': createdAt,
        'exercises': exercises,
      };
}

ChapterResponse decodeChapterResponse(dynamic data) =>
    ChapterResponse.fromJson(data as Map<String, dynamic>);

