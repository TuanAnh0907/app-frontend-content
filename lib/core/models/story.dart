// lib/core/models/story.dart
// Model dữ liệu cho bộ truyện, map từ JSON API StoryResource.

import 'genre.dart';

/// Trạng thái bộ truyện - đồng bộ với StoryStatus enum phía backend
enum StoryStatus {
  ongoing, // 0 - Đang ra
  completed, // 1 - Hoàn thành
  hiatus, // 2 - Tạm dừng
}

extension StoryStatusExt on StoryStatus {
  String get label {
    switch (this) {
      case StoryStatus.ongoing:
        return 'Đang ra';
      case StoryStatus.completed:
        return 'Hoàn thành';
      case StoryStatus.hiatus:
        return 'Tạm dừng';
    }
  }

  static StoryStatus fromValue(int value) {
    return StoryStatus.values[value.clamp(0, 2)];
  }
}

/// Bộ truyện đầy đủ (dùng cho Home card và Detail screen)
class Story {
  final int id;
  final String title;
  final String slug;
  final String author;
  final String? description;
  final String? coverImage;
  final StoryStatus status;

  // Thống kê
  final int viewCount;
  final int followCount;
  final int chapterCount;
  final int commentCount;
  final double rating;
  final int ratingCount;

  // Nhãn
  final bool isFeatured;
  final bool isHot;

  // Quan hệ
  final List<Genre> genres;

  // Trạng thái theo dõi của user hiện tại (optional)
  final bool? isBookmarked;

  // Thời gian
  final DateTime? lastChapterAt;
  final DateTime createdAt;

  const Story({
    required this.id,
    required this.title,
    required this.slug,
    required this.author,
    this.description,
    this.coverImage,
    required this.status,
    this.viewCount = 0,
    this.followCount = 0,
    this.chapterCount = 0,
    this.commentCount = 0,
    this.rating = 0.0,
    this.ratingCount = 0,
    this.isFeatured = false,
    this.isHot = false,
    this.genres = const [],
    this.isBookmarked,
    this.lastChapterAt,
    required this.createdAt,
  });

  factory Story.fromJson(Map<String, dynamic> json) {
    final statusMap = json['status'] as Map<String, dynamic>?;
    final statusValue = (statusMap?['value'] as int?) ?? 0;

    return Story(
      id: json['id'] as int,
      title: json['title'] as String,
      slug: json['slug'] as String,
      author: json['author'] as String,
      description: json['description'] as String?,
      coverImage: json['cover_image'] as String?,
      status: StoryStatusExt.fromValue(statusValue),
      viewCount: (json['view_count'] as int?) ?? 0,
      followCount: (json['follow_count'] as int?) ?? 0,
      chapterCount: (json['chapter_count'] as int?) ?? 0,
      commentCount: (json['comment_count'] as int?) ?? 0,
      rating: double.tryParse(json['rating']?.toString() ?? '0') ?? 0.0,
      ratingCount: (json['rating_count'] as int?) ?? 0,
      isFeatured: (json['is_featured'] as bool?) ?? false,
      isHot: (json['is_hot'] as bool?) ?? false,
      genres:
          (json['genres'] as List<dynamic>?)
              ?.map((g) => Genre.fromJson(g as Map<String, dynamic>))
              .toList() ??
          [],
      isBookmarked: json['is_bookmarked'] as bool?,
      lastChapterAt: json['last_chapter_at'] != null
          ? DateTime.tryParse(json['last_chapter_at'] as String)
          : null,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }
}
