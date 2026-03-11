// lib/features/home/presentation/screens/home_screen.dart
// Màn hình chính - không dùng AppBar để tránh vấn đề notch/tai thỏ.
// Layout: Body scroll + BottomNavigationBar.

import 'package:app_doctruyen/core/constants/app_colors.dart';
import 'package:app_doctruyen/core/models/genre.dart';
import 'package:app_doctruyen/core/models/story.dart';
import 'package:app_doctruyen/features/home/presentation/widgets/banner_item.dart';
import 'package:app_doctruyen/features/home/presentation/widgets/section_header.dart';
import 'package:app_doctruyen/features/home/presentation/widgets/story_card.dart';
import 'package:app_doctruyen/features/profile/presentation/screens/profile_screen.dart';
import 'package:app_doctruyen/features/ranking/presentation/screens/ranking_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentTab = 1; // 0=Tủ, 1=Khám phá, 2=Xếp Hạng, 3=Tài Khoản
  int _currentBanner = 0;
  int _selectedGenre = 0;
  final PageController _bannerController = PageController();

  final List<String> _genres = [
    'Tất cả',
    'Tiên Hiệp',
    'Kiếm Hiệp',
    'Huyền Huyễn',
    'Ngôn Tình',
    'Đô Thị',
    'Dị Năng',
    'Trọng Sinh',
  ];

  // Mock data tĩnh
  final List<Map<String, dynamic>> _banners = [
    {'title': 'Tam Quốc Từ Giao Châu Bắt Đầu', 'genre': 'Lịch Sử', 'color1': 0xFF8B0000, 'color2': 0xFF1A0000},
    {'title': 'Thiên Đạo Đồ Thư Quán', 'genre': 'Tiên Hiệp', 'color1': 0xFF1A237E, 'color2': 0xFF0D0D2B},
    {'title': 'Đấu La Đại Lục', 'genre': 'Huyền Huyễn', 'color1': 0xFF4A148C, 'color2': 0xFF1A0035},
  ];

  final _mockStories = List.generate(
    10,
    (i) => Story(
      id: i + 1,
      title: [
        'Thợ Săn Tam Giới',
        'Tổng Mạn Từ Onepiece',
        'Đệ Nhất Ngân Hà',
        'Tam Nguyên Thiên Kiếm',
        'Vạn Biến Hồn Đế',
        'Thương Sinh Giang Đạo',
        'Huyền Lực',
        'Tiên Nghịch',
        'Đề Bá',
        'Nhất Niệm Vĩnh Hằng',
      ][i],
      slug: 'story-$i',
      author: [
        'Nhĩ Căn',
        'Đường Gia Tam Thiếu',
        'Thiên Tàm Thổ Đậu',
        'Mặc Hương Đồng Xướng',
        'Lão Hổ',
        'Nam Ngư',
        'Tinh Linh',
        'Nhĩ Căn',
        'Thiên Hạ Bá Xướng',
        'Nhĩ Căn',
      ][i],
      description:
          'Câu chuyện về một thiếu niên bước vào con đường tu tiên đầy gian nan, vượt muôn ngàn thử thách để đạt tới đỉnh cao của vũ trụ.',
      coverImage: [
        'https://www.nae.vn/ttv/ttv/public/images/story/741b0dad983c3dc854fd643bbebb1fe60035b5c1040babc563bcad751a721574.jpg',
        'https://www.nae.vn/ttv/ttv/public/images/story/b2202e91fc66d8370ca045acbcb2117980e0a6e499bff0b7bb4b0349788a3680.jpg',
        'https://www.nae.vn/ttv/ttv/public/images/story/ecbd8cce7d61e08f0c64c7f4cbc1fbb7bb34735c7437147f2a1d0ca02801af69.jpg',
        'https://www.nae.vn/ttv/ttv/public/images/story/23b9f814404ee0a32d03f7d09d762075ef88b0730b0537c8f70ee36c1b37af5e.jpg',
        'https://nae.vn/ttv/ttv/public/images_user/ba16232dc5226e6921fa706d700d98aa91148ad50a6cf2a003a5f65853b09a88.jpg',
        'https://upload.wikimedia.org/wikipedia/vi/a/a2/One_Piece_vol_1.jpg',
        'https://upload.wikimedia.org/wikipedia/vi/0/07/Dragon_Ball_vol_1.jpg',
        'https://upload.wikimedia.org/wikipedia/vi/8/87/Naruto_Cover_1.jpg',
        'https://upload.wikimedia.org/wikipedia/vi/9/90/Fairy_Tail_1.jpg',
        'https://upload.wikimedia.org/wikipedia/vi/6/6f/Detective_Conan_Vol_1.jpg',
      ][i],
      status: i % 3 == 0 ? StoryStatus.completed : StoryStatus.ongoing,
      viewCount: (i + 1) * 100000,
      followCount: (i + 1) * 10000,
      chapterCount: (i + 1) * 100,
      rating: 4.5 + (i % 5) * 0.1,
      isHot: i.isEven,
      isFeatured: i < 3,
      genres: [
        Genre(id: 1, name: ['Tiên Hiệp', 'Huyền Huyễn', 'Kiếm Hiệp', 'Đô Thị', 'Trọng Sinh'][i % 5], slug: 'genre-$i'),
      ],
      createdAt: DateTime.now().subtract(Duration(days: i * 10)),
      lastChapterAt: DateTime.now().subtract(Duration(hours: i * 2)),
    ),
  );

  @override
  void dispose() {
    _bannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Làm trong suốt status bar
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(statusBarColor: Colors.transparent, statusBarIconBrightness: Brightness.dark),
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      extendBody: true, // Để body nằm dưới bottom nav
      body: _currentTab == 1
          ? _buildDiscoverTab()
          : (_currentTab == 2
              ? const RankingScreen()
              : (_currentTab == 3 ? const ProfileScreen() : _buildPlaceholderTab())),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildDiscoverTab() {
    final newStories = _mockStories.take(6).toList();
    final featured = _mockStories[1];
    final recommended = _mockStories.skip(4).take(6).toList();

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        // ── Padding top cho status bar ──────────────────────────────
        SliverToBoxAdapter(child: SizedBox(height: MediaQuery.of(context).padding.top + 8)),

        // ── Search Bar ──────────────────────────────────────────────
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(20)),
                    child: const Row(
                      children: [
                        SizedBox(width: 14),
                        Icon(Icons.search_rounded, color: AppColors.textHint, size: 18),
                        SizedBox(width: 8),
                        Text('Tìm kiếm truyện, tác giả...', style: TextStyle(color: AppColors.textHint, fontSize: 13)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(20)),
                  child: const Icon(Icons.tune_rounded, color: AppColors.textSecondary, size: 18),
                ),
              ],
            ),
          ),
        ),

        // ── Banner Slider ───────────────────────────────────────────
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Column(
              children: [
                SizedBox(
                  height: 180,
                  child: PageView.builder(
                    controller: _bannerController,
                    onPageChanged: (i) => setState(() => _currentBanner = i),
                    itemCount: _banners.length,
                    itemBuilder: (_, i) => HomeBannerItem(banner: _banners[i]),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _banners.length,
                    (i) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: _currentBanner == i ? 18 : 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: _currentBanner == i ? AppColors.accent : AppColors.divider,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // ── Genre Filter ────────────────────────────────────────────
        SliverToBoxAdapter(
          child: SizedBox(
            height: 36,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: _genres.length,
              itemBuilder: (_, i) => GestureDetector(
                onTap: () => setState(() => _selectedGenre = i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
                  decoration: BoxDecoration(
                    color: _selectedGenre == i ? AppColors.primary.withAlpha(38) : AppColors.surface,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: _selectedGenre == i ? AppColors.primary : Colors.transparent, width: 1.2),
                  ),
                  child: Text(
                    _genres[i],
                    style: TextStyle(
                      color: _selectedGenre == i ? AppColors.primary : AppColors.textSecondary,
                      fontSize: 13,
                      fontWeight: _selectedGenre == i ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: 20)),

        // ── Section Mới nhất ────────────────────────────────────────
        SliverToBoxAdapter(
          child: HomeSectionHeader(title: 'Mới nhất', onSeeAll: () {}),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: newStories.length,
              itemBuilder: (_, i) => StoryCardSmall(story: newStories[i], onTap: () => _goToDetail(newStories[i])),
            ),
          ),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: 24)),

        // ── Featured Story ──────────────────────────────────────────
        SliverToBoxAdapter(
          child: StoryCardFeatured(story: featured, onTap: () => _goToDetail(featured)),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: 24)),

        // ── Section Đề cử ───────────────────────────────────────────
        SliverToBoxAdapter(
          child: HomeSectionHeader(title: 'Đề cử', onSeeAll: () {}),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: recommended.length,
              itemBuilder: (_, i) => StoryCardSmall(story: recommended[i], onTap: () => _goToDetail(recommended[i])),
            ),
          ),
        ),

        // ── Bottom padding cho nav bar ──────────────────────────────
        SliverToBoxAdapter(child: SizedBox(height: 80 + MediaQuery.of(context).padding.bottom)),
      ],
    );
  }

  Widget _buildPlaceholderTab() {
    final labels = ['Tủ Truyện', 'Khám Phá', 'Xếp Hạng', 'Tài Khoản'];
    return Center(
      child: Text(labels[_currentTab], style: const TextStyle(color: AppColors.textSecondary, fontSize: 18)),
    );
  }

  Widget _buildBottomNav() {
    const items = [
      {'icon': Icons.library_books_outlined, 'activeIcon': Icons.library_books, 'label': 'Tủ Truyện'},
      {'icon': Icons.explore_outlined, 'activeIcon': Icons.explore, 'label': 'Khám Phá'},
      {'icon': Icons.leaderboard_outlined, 'activeIcon': Icons.leaderboard, 'label': 'Xếp Hạng'},
      {'icon': Icons.person_outline_rounded, 'activeIcon': Icons.person_rounded, 'label': 'Tài Khoản'},
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(100), blurRadius: 12, offset: const Offset(0, -2))],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 58,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (i) {
              final isActive = i == _currentTab;
              return GestureDetector(
                onTap: () => setState(() => _currentTab = i),
                behavior: HitTestBehavior.opaque,
                child: SizedBox(
                  width: 70,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        isActive ? (items[i]['activeIcon'] as IconData) : (items[i]['icon'] as IconData),
                        color: isActive ? AppColors.accent : AppColors.textHint,
                        size: 22,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        items[i]['label'] as String,
                        style: TextStyle(
                          color: isActive ? AppColors.accent : AppColors.textHint,
                          fontSize: 10,
                          fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }

  void _goToDetail(Story story) {
    context.push('/story/${story.slug}', extra: story);
  }
}
