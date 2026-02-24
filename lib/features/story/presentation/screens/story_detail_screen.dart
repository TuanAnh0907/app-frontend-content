// lib/features/story/presentation/screens/story_detail_screen.dart
// Màn hình chi tiết bộ truyện.
// Hiển thị: ảnh bìa, tên, tác giả, thống kê, mô tả collapsible,
// thể loại, danh sách chương preview, nút Đọc và Theo dõi.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:thien_dao_thu_vien/core/constants/app_colors.dart';
import 'package:thien_dao_thu_vien/core/constants/app_text_styles.dart';
import 'package:thien_dao_thu_vien/core/models/chapter.dart';
import 'package:thien_dao_thu_vien/core/models/story.dart';

class StoryDetailScreen extends StatefulWidget {
  final Story story;
  const StoryDetailScreen({super.key, required this.story});

  @override
  State<StoryDetailScreen> createState() => _StoryDetailScreenState();
}

class _StoryDetailScreenState extends State<StoryDetailScreen> {
  bool _isBookmarked = false;
  bool _isDescExpanded = false;

  // Mock chapters — thay bằng API sau
  late final List<ChapterMeta> _chapters = List.generate(
    20,
    (i) => ChapterMeta(
      id: i + 1,
      chapterNumber: i + 1,
      title: 'Chương ${i + 1}: ${_chapterTitles[i % _chapterTitles.length]}',
      wordCount: 2500 + i * 100,
      isVip: i > 15,
      viewCount: (20 - i) * 3000,
      createdAt: DateTime.now().subtract(Duration(days: (20 - i) * 2)),
    ),
  );

  static const _chapterTitles = [
    'Khai đầu',
    'Gặp gỡ kỳ duyên',
    'Bí cảnh hiển thế',
    'Cường giả lâm môn',
    'Đột phá cảnh giới',
    'Tra tra tra tra',
  ];

  Story get story => widget.story;

  @override
  void initState() {
    super.initState();
    _isBookmarked = story.isBookmarked ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // ── Collapsing header với ảnh bìa ──────────────────────────
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: AppColors.background,
            leading: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Colors.white,
              ),
              onPressed: () => context.pop(),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.share_rounded, color: Colors.white),
                onPressed: () {},
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Ảnh bìa blur làm nền
                  if (story.coverImage != null)
                    Image.network(
                      story.coverImage!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          Container(color: AppColors.surface),
                    )
                  else
                    Container(color: AppColors.surface),

                  // Gradient overlay
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.black45, Colors.black87],
                      ),
                    ),
                  ),

                  // Ảnh bìa + thống kê nhanh
                  Positioned(
                    bottom: 16,
                    left: 16,
                    right: 16,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        // Ảnh bìa
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: SizedBox(
                            width: 100,
                            height: 140,
                            child: story.coverImage != null
                                ? Image.network(
                                    story.coverImage!,
                                    fit: BoxFit.cover,
                                  )
                                : Container(
                                    color: AppColors.surfaceVariant,
                                    child: const Icon(
                                      Icons.book,
                                      color: AppColors.textHint,
                                      size: 40,
                                    ),
                                  ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        // Tên + tác giả + stats
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: story.status == StoryStatus.completed
                                      ? AppColors.success
                                      : AppColors.primaryDark,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  story.status.label,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                story.title,
                                style: AppTextStyles.heading3.copyWith(
                                  color: Colors.white,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                story.author,
                                style: AppTextStyles.bodySmall.copyWith(
                                  color: Colors.white70,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  _StatChip(
                                    icon: Icons.remove_red_eye_outlined,
                                    value: _formatCount(story.viewCount),
                                  ),
                                  const SizedBox(width: 12),
                                  _StatChip(
                                    icon: Icons.star_rounded,
                                    value: story.rating.toStringAsFixed(1),
                                    color: AppColors.accent,
                                  ),
                                  const SizedBox(width: 12),
                                  _StatChip(
                                    icon: Icons.bookmark_border_rounded,
                                    value: _formatCount(story.followCount),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Body ────────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Thể loại
                if (story.genres.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: story.genres
                          .map((g) => _GenreChip(name: g.name))
                          .toList(),
                    ),
                  ),

                const Divider(color: AppColors.divider, height: 1),

                // Thống kê chi tiết
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _DetailStat(
                        label: 'Chương',
                        value: '${story.chapterCount}',
                      ),
                      _DetailStat(
                        label: 'Lượt xem',
                        value: _formatCount(story.viewCount),
                      ),
                      _DetailStat(
                        label: 'Theo dõi',
                        value: _formatCount(story.followCount),
                      ),
                      _DetailStat(label: 'Đánh giá', value: '${story.rating}⭐'),
                    ],
                  ),
                ),

                const Divider(color: AppColors.divider, height: 1),

                // Mô tả (collapse/expand)
                GestureDetector(
                  onTap: () =>
                      setState(() => _isDescExpanded = !_isDescExpanded),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          story.description ?? 'Chưa có mô tả.',
                          maxLines: _isDescExpanded ? null : 3,
                          overflow: _isDescExpanded
                              ? TextOverflow.visible
                              : TextOverflow.ellipsis,
                          style: AppTextStyles.body.copyWith(
                            color: AppColors.textSecondary,
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _isDescExpanded ? 'Thu gọn ▲' : 'Xem thêm ▼',
                          style: AppTextStyles.caption.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const Divider(color: AppColors.divider, height: 1),

                // Header danh sách chương
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '📋 Danh sách chương',
                        style: AppTextStyles.heading3.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.list_rounded,
                          size: 16,
                          color: AppColors.primary,
                        ),
                        label: const Text(
                          'Tất cả',
                          style: TextStyle(color: AppColors.primary),
                        ),
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: const Size(0, 0),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                      ),
                    ],
                  ),
                ),

                // Preview 10 chương đầu
                ..._chapters
                    .take(10)
                    .map(
                      (ch) => _ChapterTile(
                        chapter: ch,
                        onTap: () => _openReader(ch.chapterNumber),
                      ),
                    ),

                const SizedBox(height: 100), // Padding cho bottom bar
              ],
            ),
          ),
        ],
      ),

      // ── Bottom action bar ──────────────────────────────────────────
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border(top: BorderSide(color: AppColors.divider)),
        ),
        child: Row(
          children: [
            // Nút Theo dõi
            OutlinedButton.icon(
              onPressed: () => setState(() => _isBookmarked = !_isBookmarked),
              icon: Icon(
                _isBookmarked
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_border_rounded,
                color: _isBookmarked
                    ? AppColors.accent
                    : AppColors.textSecondary,
              ),
              label: Text(
                _isBookmarked ? 'Đang theo dõi' : 'Theo dõi',
                style: TextStyle(
                  color: _isBookmarked
                      ? AppColors.accent
                      : AppColors.textSecondary,
                ),
              ),
              style: OutlinedButton.styleFrom(
                side: BorderSide(
                  color: _isBookmarked ? AppColors.accent : AppColors.textHint,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Nút Đọc
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => _openReader(1),
                icon: const Icon(Icons.play_arrow_rounded),
                label: const Text('Đọc từ đầu'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  textStyle: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openReader(int chapterNumber) {
    context.push('/story/${story.slug}/chapter/$chapterNumber', extra: story);
  }

  String _formatCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return count.toString();
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String value;
  final Color color;
  const _StatChip({
    required this.icon,
    required this.value,
    this.color = Colors.white70,
  });

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 14, color: color),
      const SizedBox(width: 4),
      Text(value, style: TextStyle(color: color, fontSize: 13)),
    ],
  );
}

class _DetailStat extends StatelessWidget {
  final String label;
  final String value;
  const _DetailStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(
        value,
        style: AppTextStyles.heading3.copyWith(
          color: AppColors.textPrimary,
          fontSize: 16,
        ),
      ),
      const SizedBox(height: 2),
      Text(
        label,
        style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary),
      ),
    ],
  );
}

class _GenreChip extends StatelessWidget {
  final String name;
  const _GenreChip({required this.name});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: AppColors.surfaceVariant,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: AppColors.primaryDark),
    ),
    child: Text(
      name,
      style: AppTextStyles.caption.copyWith(
        color: AppColors.primary,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}

class _ChapterTile extends StatelessWidget {
  final ChapterMeta chapter;
  final VoidCallback onTap;
  const _ChapterTile({required this.chapter, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: AppColors.divider, width: 0.5),
          ),
        ),
        child: Row(
          children: [
            // Số chương
            SizedBox(
              width: 40,
              child: Text(
                '${chapter.chapterNumber}',
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.textHint,
                ),
              ),
            ),
            // Tên chương
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    chapter.title,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${chapter.estimatedMinutes} phút đọc · ${chapter.viewCount} lượt xem',
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            // VIP tag
            if (chapter.isVip)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.accent.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: AppColors.accent, width: 0.5),
                ),
                child: Text(
                  'VIP',
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.accent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            const Icon(
              Icons.chevron_right_rounded,
              color: AppColors.textHint,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
