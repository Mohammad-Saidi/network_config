import 'dart:convert';

List<EmojiDto> emojiDtoFromJson(String str) =>
    List<EmojiDto>.from(json.decode(str).map((x) => EmojiDto.fromJson(x)));

String emojiDtoToJson(List<EmojiDto> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

// Top-level decoder compatible with `compute` for a list response
List<EmojiDto> decodeEmojiList(dynamic data) {
  final list = data as List<dynamic>;
  return list
      .map((e) => EmojiDto.fromJson(e as Map<String, dynamic>))
      .toList();
}

// Top-level decoder for a single post
EmojiDto decodeEmoji(dynamic data) =>
    EmojiDto.fromJson(data as Map<String, dynamic>);

class EmojiDto {
  int userId;
  int id;
  String title;
  String body;

  EmojiDto({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
  });

  factory EmojiDto.fromJson(Map<String, dynamic> json) => EmojiDto(
    userId: json["userId"],
    id: json["id"],
    title: json["title"],
    body: json["body"],
  );

  Map<String, dynamic> toJson() => {
    "userId": userId,
    "id": id,
    "title": title,
    "body": body,
  };
}
