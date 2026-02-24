// lib/features/home/presentation/screens/home_screen.dart
// Màn hình trang chủ.
// Hiển thị 3 section: Hot, Mới cập nhật, Hoàn thành.
// TODO: Kết nối API thật thông qua Riverpod provider (hiện dùng mock data).

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:thien_dao_thu_vien/core/constants/app_colors.dart';
import 'package:thien_dao_thu_vien/core/constants/app_text_styles.dart';
import 'package:thien_dao_thu_vien/core/models/story.dart';
import 'package:thien_dao_thu_vien/core/models/genre.dart';
import 'package:thien_dao_thu_vien/features/home/presentation/widgets/story_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // ── Mock data (thay bằng Riverpod provider sau) ──────────────────────────
  final _mockStories = List.generate(
    12,
    (i) => Story(
      id: i + 1,
      title: [
        'Thiên Đạo Đồ Thư Quán',
        'Đấu La Đại Lục',
        'Vũ Luyện Đỉnh Phong',
        'Toàn Chức Pháp Sư',
        'Phàm Nhân Tu Tiên',
        'Trạch Thiên Ký',
        'Ngã Là Đại Thần Tiên',
        'Thần Mộ',
        'Tiên Nghịch',
        'Đế Bá',
        'Huyền Giới Chi Vương',
        'Nhất Niệm Vĩnh Hằng',
      ][i],
      slug: 'story-$i',
      author: 'Nhĩ Căn',
      description:
          'Câu chuyện về một thiếu niên từ thế giới bình thường bước vào con đường tu tiên đầy gian nan...',
      coverImage: null,
      status: i % 3 == 0
          ? StoryStatus.completed
          : i % 3 == 1
          ? StoryStatus.ongoing
          : StoryStatus.hiatus,
      viewCount: (i + 1) * 10000,
      followCount: (i + 1) * 1000,
      chapterCount: (i + 1) * 100,
      rating: 4.2 + (i % 5) * 0.1,
      isHot: i.isEven,
      isFeatured: i < 3,
      genres: [
        Genre(id: 1, name: 'Tiên Hiệp', slug: 'tien-hiep'),
        Genre(id: 2, name: 'Huyền Huyễn', slug: 'huyen-huyen'),
      ],
      createdAt: DateTime.now().subtract(Duration(days: i * 10)),
      lastChapterAt: DateTime.now().subtract(Duration(hours: i * 2)),
    ),
  );
  // ─────────────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final hotStories = _mockStories.where((s) => s.isHot).toList();
    final newStories = _mockStories.take(8).toList();
    final completedStories = _mockStories
        .where((s) => s.status == StoryStatus.completed)
        .toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // ── App Bar ─────────────────────────────────────────────────
          SliverAppBar(
            backgroundColor: AppColors.background,
            floating: true,
            snap: true,
            centerTitle: false,
            title: Row(
              children: [
                const Icon(
                  Icons.auto_stories,
                  color: AppColors.primary,
                  size: 26,
                ),
                const SizedBox(width: 8),
                Text(
                  'Thiên Đạo',
                  style: AppTextStyles.heading2.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            actions: [
              IconButton(
                icon: const Icon(
                  Icons.search_rounded,
                  color: AppColors.textPrimary,
                ),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(
                  Icons.notifications_outlined,
                  color: AppColors.textPrimary,
                ),
                onPressed: () {},
              ),
            ],
          ),

          // ── Body ────────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: RefreshIndicator(
              color: AppColors.primary,
              backgroundColor: AppColors.surface,
              onRefresh: () async {
                await Future.delayed(const Duration(seconds: 1));
              },
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  // Section: Truyện hot
                  _SectionHeader(title: '🔥 Truyện Hot', onSeeAll: () {}),
                  _HorizontalStoryList(stories: hotStories, onTap: _goToDetail),
                  const SizedBox(height: 20),

                  // Section: Mới cập nhật
                  _SectionHeader(title: '🆕 Mới cập nhật', onSeeAll: () {}),
                  _HorizontalStoryList(stories: newStories, onTap: _goToDetail),
                  const SizedBox(height: 20),

                  // Section: Hoàn thành
                  _SectionHeader(title: '✅ Truyện Hoàn Thành', onSeeAll: () {}),
                  _GridStoryList(stories: completedStories, onTap: _goToDetail),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _goToDetail(Story story) {
    context.push('/story/${story.slug}', extra: story);
  }
}

// ── Sub-widgets ──────────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onSeeAll;

  const _SectionHeader({required this.title, required this.onSeeAll});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: AppTextStyles.heading3.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          TextButton(
            onPressed: onSeeAll,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primary,
              padding: EdgeInsets.zero,
              minimumSize: const Size(0, 0),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: const Text('Xem tất cả →'),
          ),
        ],
      ),
    );
  }
}

class _HorizontalStoryList extends StatelessWidget {
  final List<Story> stories;
  final void Function(Story) onTap;

  const _HorizontalStoryList({required this.stories, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: stories.length,
        itemBuilder: (_, i) => StoryCardHorizontal(
          story: stories[i],
          onTap: () => onTap(stories[i]),
        ),
      ),
    );
  }
}

class _GridStoryList extends StatelessWidget {
  final List<Story> stories;
  final void Function(Story) onTap;

  const _GridStoryList({required this.stories, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.52,
        ),
        itemCount: stories.length,
        itemBuilder: (_, i) =>
            StoryCard(story: stories[i], onTap: () => onTap(stories[i])),
      ),
    );
  }
}
