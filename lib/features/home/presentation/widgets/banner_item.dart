import 'package:app_doctruyen/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class HomeBannerItem extends StatelessWidget {
  final Map<String, dynamic> banner;

  const HomeBannerItem({super.key, required this.banner});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(banner['color1'] as int), Color(banner['color2'] as int)],
            ),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Hiệu ứng ánh sáng góc
              Positioned(
                top: -30,
                right: -20,
                child: Container(
                  width: 130,
                  height: 130,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withAlpha(20)),
                ),
              ),
              // Nội dung
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withAlpha(50),
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: AppColors.accent.withAlpha(128), width: 1),
                      ),
                      child: Text(
                        banner['genre'] as String,
                        style: const TextStyle(color: AppColors.accent, fontSize: 11, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      banner['title'] as String,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
