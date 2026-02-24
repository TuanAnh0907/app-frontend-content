// lib/core/models/genre.dart
// Model dữ liệu cho thể loại truyện, map từ JSON API trả về.

/// Thể loại truyện (Tiên Hiệp, Huyền Huyễn, Đô Thị...)
class Genre {
  final int id;
  final String name;
  final String slug;
  final String? description;
  final int storyCount;

  const Genre({
    required this.id,
    required this.name,
    required this.slug,
    this.description,
    this.storyCount = 0,
  });

  factory Genre.fromJson(Map<String, dynamic> json) => Genre(
    id: json['id'] as int,
    name: json['name'] as String,
    slug: json['slug'] as String,
    description: json['description'] as String?,
    storyCount: (json['story_count'] as int?) ?? 0,
  );
}
