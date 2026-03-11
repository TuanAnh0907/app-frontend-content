import 'package:app_doctruyen/core/constants/app_colors.dart';
import 'package:app_doctruyen/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final genres = ['Tiên Hiệp', 'Huyền Huyễn', 'Dị Giới', 'Đô Thị', 'Kỳ Ảo', 'Xuyên Không'];

    final sampleStories = List.generate(6, (i) => {'title': 'Truyện mẫu ${i + 1}', 'author': 'Tác giả ${i + 1}'});

    return Scaffold(
      appBar: AppBar(title: const Text('Khám phá'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Thể loại nổi bật', style: AppTextStyles.heading3.copyWith(color: AppColors.textPrimary)),
            const SizedBox(height: 8),
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (ctx, i) => Chip(label: Text(genres[i]), backgroundColor: AppColors.surface),
                separatorBuilder: (context, index) => const SizedBox(width: 8),
                itemCount: genres.length,
              ),
            ),
            const SizedBox(height: 16),
            Text('Gợi ý cho bạn', style: AppTextStyles.heading3.copyWith(color: AppColors.textPrimary)),
            const SizedBox(height: 8),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.72,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                ),
                itemCount: sampleStories.length,
                itemBuilder: (ctx, i) => Container(
                  decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(10)),
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: Container(color: Colors.grey.shade300)),
                      const SizedBox(height: 8),
                      Text(sampleStories[i]['title']!, style: AppTextStyles.h2.copyWith(color: AppColors.textPrimary)),
                      const SizedBox(height: 4),
                      Text(
                        sampleStories[i]['author']!,
                        style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
