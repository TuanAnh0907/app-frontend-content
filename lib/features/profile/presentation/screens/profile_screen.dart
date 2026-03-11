import 'package:app_doctruyen/core/constants/app_colors.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
          SliverToBoxAdapter(
            child: SizedBox(height: MediaQuery.of(context).padding.top + 20),
          ),
          
          // ── User Header ─────────────────────────────────────────────
          SliverToBoxAdapter(
            child: _buildUserHeader(),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),

          // ── Stats Row ───────────────────────────────────────────────
          SliverToBoxAdapter(
            child: _buildStatsRow(),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),

          // ── Settings Menu ───────────────────────────────────────────
          SliverToBoxAdapter(
            child: _buildSettingsMenu(),
          ),
          
          // ── Spacer for Bottom Nav ───────────────────────────────────
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }

  Widget _buildUserHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          // Avatar
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary.withAlpha(50), width: 3),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(36),
              child: CachedNetworkImage(
                imageUrl: 'https://i.pravatar.cc/150?u=a042581f4e29026704d', // Mock avatar
                fit: BoxFit.cover,
                placeholder: (context, url) => const Center(child: CircularProgressIndicator(strokeWidth: 2)),
                errorWidget: (context, url, error) => const Icon(Icons.person, color: AppColors.textHint, size: 40),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Độc giả 987654',
                  style: TextStyle(color: AppColors.textPrimary, fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  'ID: 987654 • Tham gia 2 tháng trước',
                  style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
                ),
                const SizedBox(height: 8),
                // VIP Tag
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.accent.withAlpha(30),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.accent.withAlpha(100)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.workspace_premium_rounded, color: AppColors.accent, size: 14),
                      const SizedBox(width: 4),
                      const Text(
                        'Thành viên thường',
                        style: TextStyle(color: AppColors.accent, fontSize: 11, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Edit Button
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.edit_outlined, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
             BoxShadow(color: Colors.black.withAlpha(5), blurRadius: 10, offset: const Offset(0, 4)),
          ]
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildStatItem('Chương đã đọc', '1,284'),
            _buildDivider(),
            _buildStatItem('Xu tích luỹ', '125'),
            _buildDivider(),
            _buildStatItem('Phiếu đề cử', '5'),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(color: AppColors.textPrimary, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 30,
      width: 1,
      color: AppColors.divider,
    );
  }

  Widget _buildSettingsMenu() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
             BoxShadow(color: Colors.black.withAlpha(5), blurRadius: 10, offset: const Offset(0, 4)),
          ]
        ),
        child: Column(
          children: [
            _buildListTile(Icons.account_circle_outlined, 'Quản lý tài khoản', Colors.blue),
            const Divider(height: 1, color: AppColors.divider, indent: 56),
            _buildListTile(Icons.diamond_outlined, 'Nâng cấp VIP / Nạp xu', AppColors.accent),
            const Divider(height: 1, color: AppColors.divider, indent: 56),
            _buildListTile(Icons.palette_outlined, 'Giao diện & Hiển thị', Colors.purple),
            const Divider(height: 1, color: AppColors.divider, indent: 56),
            _buildListTile(Icons.menu_book_rounded, 'Cài đặt đọc truyện', Colors.green),
            const Divider(height: 1, color: AppColors.divider, indent: 56),
            _buildListTile(Icons.cleaning_services_outlined, 'Xoá bộ nhớ đệm (124 MB)', Colors.grey),
            const Divider(height: 1, color: AppColors.divider, indent: 56),
            _buildListTile(Icons.headset_mic_outlined, 'Liên hệ hỗ trợ', Colors.teal),
            const Divider(height: 1, color: AppColors.divider, indent: 56),
            _buildListTile(Icons.logout_rounded, 'Đăng xuất', AppColors.error),
          ],
        ),
      ),
    );
  }

  Widget _buildListTile(IconData icon, String title, Color iconColor) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: iconColor.withAlpha(20),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: iconColor, size: 22),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: title == 'Đăng xuất' ? AppColors.error : AppColors.textPrimary,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textHint, size: 20),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      onTap: () {},
    );
  }
}
