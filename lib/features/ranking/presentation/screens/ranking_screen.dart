import 'package:app_doctruyen/core/constants/app_colors.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class RankingScreen extends StatefulWidget {
  const RankingScreen({super.key});

  @override
  State<RankingScreen> createState() => _RankingScreenState();
}

class _RankingScreenState extends State<RankingScreen> {
  int _currentTab = 0;
  final List<String> _tabs = ['Lượt đọc', 'Đề cử', 'Mở khóa', 'Tặng thưởng'];

  final List<Map<String, dynamic>> _mockStories = [
    {
      'title': 'Ma Chủng',
      'author': 'Vệ Huyễn Hy',
      'genre': 'TIÊN HIỆP',
      'cover':
          'https://www.nae.vn/ttv/ttv/public/images/story/741b0dad983c3dc854fd643bbebb1fe60035b5c1040babc563bcad751a721574.jpg',
      'rating': 4.9,
      'views': 1457,
    },
    {
      'title': 'Lãng Nhân: Mỹ Nữ, Mời Tư Vấn',
      'author': 'Nhất Thế Tiêu Dao',
      'genre': 'HUYỄN HUYỄN',
      'cover':
          'https://www.nae.vn/ttv/ttv/public/images/story/b2202e91fc66d8370ca045acbcb2117980e0a6e499bff0b7bb4b0349788a3680.jpg',
      'rating': 4.9,
      'views': 730,
    },
    {
      'title': 'Huyền Lực',
      'author': 'Vệ Huyễn Hy',
      'genre': 'TIÊN HIỆP',
      'cover':
          'https://www.nae.vn/ttv/ttv/public/images/story/ecbd8cce7d61e08f0c64c7f4cbc1fbb7bb34735c7437147f2a1d0ca02801af69.jpg',
      'rating': 4.9,
      'views': 2078,
    },
    {
      'title': 'Đấu La: Khí Vận Chi Nữ? Cơ Duyên? Tất Cả Là Của Ta!',
      'author': 'Huy Không Vô Ngân',
      'genre': 'ĐỒNG NHÂN',
      'cover':
          'https://www.nae.vn/ttv/ttv/public/images/story/23b9f814404ee0a32d03f7d09d762075ef88b0730b0537c8f70ee36c1b37af5e.jpg',
      'rating': 5.0,
      'views': 653,
    },
    {
      'title': 'Vạn Biến Hồn Đế',
      'author': 'Thập Vĩ Hồ',
      'genre': 'HUYỄN HUYỄN',
      'cover':
          'https://nae.vn/ttv/ttv/public/images_user/ba16232dc5226e6921fa706d700d98aa91148ad50a6cf2a003a5f65853b09a88.jpg',
      'rating': 4.8,
      'views': 3269,
    },
    {
      'title': 'Thương Sinh Giang Đạo',
      'author': 'Nam Ngư',
      'genre': 'TIÊN HIỆP',
      'cover': 'https://upload.wikimedia.org/wikipedia/vi/a/a2/One_Piece_vol_1.jpg',
      'rating': 4.7,
      'views': 1200,
    },
    {
      'title': 'Đệ Nhất Ngân Hà',
      'author': 'Thiên Tàm Thổ Đậu',
      'genre': 'KHOA HUYỄN',
      'cover': 'https://upload.wikimedia.org/wikipedia/vi/0/07/Dragon_Ball_vol_1.jpg',
      'rating': 4.6,
      'views': 5400,
    },
    {
      'title': 'Tiên Nghịch',
      'author': 'Nhĩ Căn',
      'genre': 'TIÊN HIỆP',
      'cover': 'https://upload.wikimedia.org/wikipedia/vi/8/87/Naruto_Cover_1.jpg',
      'rating': 4.9,
      'views': 8900,
    },
  ];

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(statusBarColor: Colors.transparent, statusBarIconBrightness: Brightness.dark),
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: MediaQuery.of(context).padding.top + 8)),

          const SliverToBoxAdapter(child: SizedBox(height: 16)),

          // Header Tabs
          SliverToBoxAdapter(child: _buildTabs()),

          const SliverToBoxAdapter(child: Divider(height: 4, color: AppColors.divider)),

          // List
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final isLast = index == _mockStories.length - 1;
              final item = _mockStories[index];
              return Padding(
                padding: EdgeInsets.only(bottom: isLast ? 100 : 0), // Bottom padding for nav bar
                child: _RankingItem(index: index + 1, data: item),
              );
            }, childCount: _mockStories.length),
          ),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    return SizedBox(
      height: 48,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _tabs.length,
        itemBuilder: (context, index) {
          final isSelected = _currentTab == index;
          return GestureDetector(
            onTap: () {
              setState(() {
                _currentTab = index;
              });
            },
            child: Container(
              margin: const EdgeInsets.only(right: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    _tabs[index],
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                      color: isSelected ? AppColors.textPrimary : AppColors.textHint,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    height: 3,
                    width: 32,
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.textPrimary : Colors.transparent,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _RankingItem extends StatelessWidget {
  final int index;
  final Map<String, dynamic> data;

  const _RankingItem({required this.index, required this.data});

  @override
  Widget build(BuildContext context) {
    Color rankColor;
    if (index == 1) {
      rankColor = const Color(0xFFFFD700); // Vàng
    } else if (index == 2) {
      rankColor = const Color(0xFFFFA500); // Cam
    } else if (index == 3) {
      rankColor = const Color(0xFFFF6347); // Cam đỏ
    } else {
      rankColor = const Color(0xFF3B5998); // Xanh đậm
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.background, width: 4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: CachedNetworkImage(
              imageUrl: data['cover'],
              width: 72,
              height: 96,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                width: 72,
                height: 96,
                color: AppColors.surfaceVariant,
                child: const Center(child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.primary)),
              ),
              errorWidget: (context, url, error) => Container(
                width: 72,
                height: 96,
                color: AppColors.surfaceVariant,
                child: const Icon(Icons.image, color: AppColors.textHint),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '#${data['genre']}',
                  style: const TextStyle(
                    color: Color(0xFF6A9BC3), // Biểu tượng màu xanh nhạt
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(color: rankColor, shape: BoxShape.circle),
                      alignment: Alignment.center,
                      child: Text(
                        index.toString(),
                        style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        data['title'],
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          height: 1.3,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(data['author'], style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star, color: AppColors.textHint, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      data['rating'].toString(),
                      style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                    ),
                    const SizedBox(width: 16),
                    const Icon(Icons.menu_book, color: AppColors.textHint, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      data['views'].toString(),
                      style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
