// lib/core/models/chapter.dart
// Model dữ liệu cho chương truyện.
// ChapterMeta: dùng cho danh sách chương (không có content)
// Chapter: dùng cho màn đọc (có content đầy đủ)

/// Metadata chương — dùng trong danh sách chương
class ChapterMeta {
  final int id;
  final int chapterNumber;
  final String title;
  final int? wordCount;
  final bool isVip;
  final int viewCount;
  final DateTime? publishedAt;
  final DateTime createdAt;

  const ChapterMeta({
    required this.id,
    required this.chapterNumber,
    required this.title,
    this.wordCount,
    this.isVip = false,
    this.viewCount = 0,
    this.publishedAt,
    required this.createdAt,
  });

  factory ChapterMeta.fromJson(Map<String, dynamic> json) => ChapterMeta(
    id: json['id'] as int,
    chapterNumber: json['chapter_number'] as int,
    title: json['title'] as String,
    wordCount: json['word_count'] as int?,
    isVip: (json['is_vip'] as bool?) ?? false,
    viewCount: (json['view_count'] as int?) ?? 0,
    publishedAt: json['published_at'] != null
        ? DateTime.tryParse(json['published_at'] as String)
        : null,
    createdAt: DateTime.parse(json['created_at'] as String),
  );

  /// Thời gian đọc ước tính (phút) — 200 từ/phút
  int get estimatedMinutes => ((wordCount ?? 2000) / 200).ceil();
}

/// Chương đầy đủ (có content) — dùng trong Reader screen
class Chapter extends ChapterMeta {
  final int storyId;
  final String content;
  final ChapterMeta? prevChapter;
  final ChapterMeta? nextChapter;

  const Chapter({
    required super.id,
    required this.storyId,
    required super.chapterNumber,
    required super.title,
    required this.content,
    super.wordCount,
    super.isVip,
    super.viewCount,
    super.publishedAt,
    required super.createdAt,
    this.prevChapter,
    this.nextChapter,
  });

  factory Chapter.fromJson(Map<String, dynamic> json) {
    final chapterJson = json['chapter'] as Map<String, dynamic>? ?? json;
    final prevJson = json['prev_chapter'] as Map<String, dynamic>?;
    final nextJson = json['next_chapter'] as Map<String, dynamic>?;

    return Chapter(
      id: chapterJson['id'] as int,
      storyId: (chapterJson['story_id'] as int?) ?? 0,
      chapterNumber: chapterJson['chapter_number'] as int,
      title: chapterJson['title'] as String,
      content: chapterJson['content'] as String? ?? '',
      wordCount: chapterJson['word_count'] as int?,
      isVip: (chapterJson['is_vip'] as bool?) ?? false,
      viewCount: (chapterJson['view_count'] as int?) ?? 0,
      publishedAt: chapterJson['published_at'] != null
          ? DateTime.tryParse(chapterJson['published_at'] as String)
          : null,
      createdAt: DateTime.parse(chapterJson['created_at'] as String),
      prevChapter: prevJson != null ? ChapterMeta.fromJson(prevJson) : null,
      nextChapter: nextJson != null ? ChapterMeta.fromJson(nextJson) : null,
    );
  }
}
