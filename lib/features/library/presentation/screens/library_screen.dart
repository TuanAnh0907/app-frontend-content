import 'package:app_doctruyen/core/constants/app_colors.dart';
import 'package:app_doctruyen/core/constants/app_text_styles.dart';
import 'package:app_doctruyen/core/models/story.dart';
import 'package:app_doctruyen/features/library/presentation/widgets/library_story_card.dart';
import 'package:flutter/material.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Generate static mockup stories
    final List<Story> mockHistory = [
      Story(
        id: 1,
        title: 'Diệt Môn Đêm, Ta Dịch Cân Kinh Đại Viên Mãn!',
        slug: 'diet-mon-dem',
        author: 'Tác giả 1',
        status: StoryStatus.ongoing,
        coverImage: 'https://picsum.photos/id/237/200/300',
        createdAt: DateTime.now(),
      ),
      Story(
        id: 2,
        title: 'Đa Tử Đa Phúc: Khai Cục Kim Đan Kỳ',
        slug: 'da-tu-da-phuc',
        author: 'Tác giả 2',
        status: StoryStatus.ongoing,
        coverImage: 'https://picsum.photos/id/10/200/300',
        createdAt: DateTime.now(),
      ),
      Story(
        id: 3,
        title: 'Ta Vì Gia Tộc Trải Sẵn Tiên Lộ',
        slug: 'ta-vi-gia-toc',
        author: 'Tác giả 3',
        status: StoryStatus.ongoing,
        coverImage: 'https://picsum.photos/id/20/200/300',
        createdAt: DateTime.now(),
      ),
      Story(
        id: 4,
        title: 'Theo Môn Phái Võ Lâm Đến Trường Sinh Tiên Môn',
        slug: 'theo-mon-phai',
        author: 'Tác giả 4',
        status: StoryStatus.ongoing,
        coverImage: 'https://picsum.photos/id/30/200/300',
        createdAt: DateTime.now(),
      ),
    ];

    final List<Story> mockBookmarks = [
      Story(
        id: 2,
        title: 'Đa Tử Đa Phúc: Khai Cục Kim Đan Kỳ',
        slug: 'da-tu-da-phuc',
        author: 'Tác giả 2',
        status: StoryStatus.ongoing,
        coverImage: 'https://picsum.photos/id/10/200/300',
        createdAt: DateTime.now(),
      ),
      Story(
        id: 1,
        title: 'Diệt Môn Đêm, Ta Dịch Cân Kinh Đại Viên Mãn!',
        slug: 'diet-mon',
        author: 'Tác giả 1',
        status: StoryStatus.ongoing,
        coverImage: 'https://picsum.photos/id/237/200/300',
        createdAt: DateTime.now(),
      ),
      Story(
        id: 5,
        title: 'Từ Thị Gia Tộc, Phù Đạo Cầu Trường Sinh',
        slug: 'tu-thi-gia-toc',
        author: 'Tác giả 5',
        status: StoryStatus.ongoing,
        coverImage: 'https://picsum.photos/id/40/200/300',
        createdAt: DateTime.now(),
      ),
    ];

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Tủ Truyện', style: AppTextStyles.h2),
          backgroundColor: AppColors.background,
          elevation: 0,
          actions: [
            IconButton(
              icon: const Icon(Icons.search, color: AppColors.textPrimary),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.settings, color: AppColors.textPrimary),
              onPressed: () {},
            ),
          ],
          bottom: TabBar(
            indicatorColor: AppColors.textPrimary,
            labelColor: AppColors.textPrimary,
            unselectedLabelColor: AppColors.textSecondary,
            indicatorSize: TabBarIndicatorSize.tab,
            labelStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            unselectedLabelStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
            tabs: const [
              Tab(text: 'Lịch sử'),
              Tab(text: 'Đánh dấu'),
            ],
          ),
        ),
        backgroundColor: AppColors.background,
        body: TabBarView(
          children: [
            // History Tab
            ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              itemCount: mockHistory.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final story = mockHistory[index];
                final progress = [ '1/279', '133/626', '153/880', '80/379' ][index];
                return LibraryStoryCard(
                  story: story,
                  readingProgress: 'Đã đọc $progress',
                  isHistory: true,
                  onTap: () {},
                );
              },
            ),
            // Bookmarks Tab
            ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              itemCount: mockBookmarks.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final story = mockBookmarks[index];
                return LibraryStoryCard(
                  story: story,
                  isHistory: false,
                  onTap: () {},
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
