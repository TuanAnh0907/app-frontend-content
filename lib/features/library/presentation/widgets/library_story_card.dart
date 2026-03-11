import 'package:app_doctruyen/core/constants/app_colors.dart';
import 'package:app_doctruyen/core/constants/app_text_styles.dart';
import 'package:app_doctruyen/core/models/story.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class LibraryStoryCard extends StatelessWidget {
  final Story story;
  final String? readingProgress; // e.g., "Đã đọc 1/279"
  final VoidCallback onTap;
  final VoidCallback? onMoreTap;
  final bool isHistory; // To show the mute notification icon and progress

  const LibraryStoryCard({
    super.key,
    required this.story,
    required this.onTap,
    this.readingProgress,
    this.onMoreTap,
    this.isHistory = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        color: Colors.transparent, // Ensure the whole row is clickable
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cover Image
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: SizedBox(
                width: 60,
                height: 85,
                child: _CoverImage(url: story.coverImage),
              ),
            ),
            const SizedBox(width: 12),
            // Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 4),
                  Text(
                    story.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w500,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 6),
                  if (isHistory && readingProgress != null)
                    Text(
                      readingProgress!,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  if (!isHistory) // For bookmarks, maybe show author
                    Text(
                      story.author,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                ],
              ),
            ),
            // Actions
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isHistory)
                  IconButton(
                    icon: const Icon(Icons.notifications_off_rounded, color: AppColors.textSecondary, size: 20),
                    onPressed: () {},
                    constraints: const BoxConstraints(),
                    padding: const EdgeInsets.all(8),
                  ),
                IconButton(
                  icon: const Icon(Icons.more_vert_rounded, color: AppColors.textSecondary),
                  onPressed: onMoreTap,
                  constraints: const BoxConstraints(),
                  padding: const EdgeInsets.all(8),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CoverImage extends StatelessWidget {
  final String? url;

  const _CoverImage({this.url});

  @override
  Widget build(BuildContext context) {
    if (url == null || url!.isEmpty) {
      return Container(
        color: AppColors.surfaceVariant,
        child: const Center(child: Icon(Icons.book_rounded, color: AppColors.textHint, size: 24)),
      );
    }
    return CachedNetworkImage(
      imageUrl: url!,
      fit: BoxFit.cover,
      placeholder: (context, url) => Container(
        color: AppColors.surfaceVariant,
        child: const Center(child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.primary)),
      ),
      errorWidget: (context, url, error) => Container(
        color: AppColors.surfaceVariant,
        child: const Center(child: Icon(Icons.book_rounded, color: AppColors.textHint, size: 24)),
      ),
    );
  }
}
