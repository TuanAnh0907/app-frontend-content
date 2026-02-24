// lib/features/reader/presentation/screens/reader_screen.dart
// Màn hình đọc truyện — quan trọng nhất của app.
//
// Tính năng:
//   - Hiển thị nội dung text mượt, scrollable
//   - Tap giữa màn → mở/đóng top + bottom bar
//   - Bottom sheet cài đặt: font size, line height, theme (Dark/Light/Sepia)
//   - Nút Prev / Next chương
//   - Lưu tiến độ tự động (TODO: kết nối API)
//   - Hiển thị % progress đọc

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:thien_dao_thu_vien/core/constants/app_colors.dart';
import 'package:thien_dao_thu_vien/core/constants/app_text_styles.dart';
import 'package:thien_dao_thu_vien/core/models/chapter.dart';
import 'package:thien_dao_thu_vien/core/models/story.dart';

/// Cài đặt giao diện Reader — lưu local (SharedPreferences sau)
class ReaderSettings {
  final double fontSize;
  final double lineHeight;
  final ReaderTheme theme;

  const ReaderSettings({
    this.fontSize = 17.0,
    this.lineHeight = 1.85,
    this.theme = ReaderTheme.dark,
  });

  ReaderSettings copyWith({
    double? fontSize,
    double? lineHeight,
    ReaderTheme? theme,
  }) => ReaderSettings(
    fontSize: fontSize ?? this.fontSize,
    lineHeight: lineHeight ?? this.lineHeight,
    theme: theme ?? this.theme,
  );
}

enum ReaderTheme { dark, light, sepia }

extension ReaderThemeExt on ReaderTheme {
  Color get background => switch (this) {
    ReaderTheme.dark => const Color(0xFF121212),
    ReaderTheme.light => const Color(0xFFF5F5F5),
    ReaderTheme.sepia => const Color(0xFFF8F0E3),
  };

  Color get textColor => switch (this) {
    ReaderTheme.dark => const Color(0xFFDDDDDD),
    ReaderTheme.light => const Color(0xFF212121),
    ReaderTheme.sepia => const Color(0xFF3E2318),
  };

  String get label => switch (this) {
    ReaderTheme.dark => 'Tối',
    ReaderTheme.light => 'Sáng',
    ReaderTheme.sepia => 'Sepia',
  };
}

class ReaderScreen extends StatefulWidget {
  final Story story;
  final Chapter chapter;

  const ReaderScreen({super.key, required this.story, required this.chapter});

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  late Chapter _chapter = widget.chapter;
  ReaderSettings _settings = const ReaderSettings();
  final _scrollController = ScrollController();

  bool _showBars = true;
  double _readPercent = 0.0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    // Ẩn status bar khi vào đọc
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final max = _scrollController.position.maxScrollExtent;
    if (max == 0) return;
    setState(() {
      _readPercent = _scrollController.offset / max;
    });
  }

  void _toggleBars() {
    setState(() => _showBars = !_showBars);
    if (_showBars) {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    } else {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bg = _settings.theme.background;
    final textColor = _settings.theme.textColor;

    return Scaffold(
      backgroundColor: bg,
      body: GestureDetector(
        onTap: _toggleBars,
        child: Stack(
          children: [
            // ── Nội dung chương ────────────────────────────────────
            SingleChildScrollView(
              controller: _scrollController,
              padding: const EdgeInsets.fromLTRB(20, 80, 20, 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tiêu đề chương
                  Text(
                    _chapter.title,
                    style: TextStyle(
                      color: textColor,
                      fontSize: _settings.fontSize + 4,
                      fontWeight: FontWeight.bold,
                      height: 1.4,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  // Nội dung
                  Text(
                    _chapter.content.isEmpty ? _mockContent : _chapter.content,
                    style: TextStyle(
                      color: textColor,
                      fontSize: _settings.fontSize,
                      height: _settings.lineHeight,
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
            ),

            // ── Top bar ─────────────────────────────────────────────
            AnimatedPositioned(
              duration: const Duration(milliseconds: 250),
              top: _showBars ? 0 : -80,
              left: 0,
              right: 0,
              child: Container(
                color: Colors.black87,
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).padding.top + 4,
                  left: 4,
                  right: 16,
                  bottom: 8,
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                      onPressed: () => context.pop(),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.story.title,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            'Chương ${_chapter.chapterNumber}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.settings_rounded,
                        color: Colors.white70,
                      ),
                      onPressed: _openSettings,
                    ),
                  ],
                ),
              ),
            ),

            // ── Progress bar + Bottom bar ────────────────────────────
            AnimatedPositioned(
              duration: const Duration(milliseconds: 250),
              bottom: _showBars ? 0 : -100,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  // Progress bar
                  LinearProgressIndicator(
                    value: _readPercent,
                    backgroundColor: Colors.black26,
                    valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                    minHeight: 2,
                  ),
                  Container(
                    color: Colors.black87,
                    padding: EdgeInsets.only(
                      bottom: MediaQuery.of(context).padding.bottom + 8,
                      top: 8,
                      left: 16,
                      right: 16,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Prev
                        _NavButton(
                          label: '← Chương trước',
                          enabled: _chapter.prevChapter != null,
                          onTap: () {
                            // TODO: load prev chapter
                          },
                        ),

                        // Progress %
                        Text(
                          '${(_readPercent * 100).toInt()}%',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),

                        // Next
                        _NavButton(
                          label: 'Chương sau →',
                          enabled: _chapter.nextChapter != null,
                          onTap: () {
                            // TODO: load next chapter
                          },
                          alignRight: true,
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
    );
  }

  // Mở panel cài đặt font/theme
  void _openSettings() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => _ReaderSettingsSheet(
        settings: _settings,
        onChanged: (s) => setState(() => _settings = s),
      ),
    );
  }

  // Mock content khi không có API
  static const _mockContent = '''
Trên đỉnh Thiên Vân Sơn, mây mù bao phủ bốn phía, gió lạnh thổi từng cơn. Lâm Phong đứng trên vách đá cheo leo, nhìn ra cõi trời mênh mông bên dưới.

Mười năm khổ luyện. Mười năm chịu đựng sự khinh thường của người đời. Hôm nay, ngày này, chàng cuối cùng đã đột phá qua cảnh giới Ngưng Khí, bước chân vào con đường tu tiên chân chính.

"Thiên Đạo vô tình, ta tự tìm đường của ta." Chàng thấp giọng nói, ánh mắt kiên định như đá.

Đột nhiên, một luồng linh khí từ đỉnh núi ào xuống, cuộn xoáy quanh chàng như một cơn lốc vô hình. Trong đan điền, hạt kim đan nhỏ xíu bắt đầu phát sáng, tỏa ra hơi ấm lan khắp toàn thân...

Đây mới chỉ là sự bắt đầu.

Trên đỉnh Thiên Vân Sơn, mây mù bao phủ bốn phía, gió lạnh thổi từng cơn. Lâm Phong đứng trên vách đá cheo leo, nhìn ra cõi trời mênh mông bên dưới.

Mười năm khổ luyện. Mười năm chịu đựng sự khinh thường của người đời. Hôm nay, ngày này, chàng cuối cùng đã đột phá qua cảnh giới Ngưng Khí, bước chân vào con đường tu tiên chân chính.

"Thiên Đạo vô tình, ta tự tìm đường của ta." Chàng thấp giọng nói, ánh mắt kiên định như đá.

Đột nhiên, một luồng linh khí từ đỉnh núi ào xuống, cuộn xoáy quanh chàng như một cơn lốc vô hình. Trong đan điền, hạt kim đan nhỏ xíu bắt đầu phát sáng, tỏa ra hơi ấm lan khắp toàn thân...

Đây mới chỉ là sự bắt đầu.

Trên đỉnh Thiên Vân Sơn, mây mù bao phủ bốn phía, gió lạnh thổi từng cơn. Lâm Phong đứng trên vách đá cheo leo, nhìn ra cõi trời mênh mông bên dưới.

Mười năm khổ luyện. Mười năm chịu đựng sự khinh thường của người đời. Hôm nay, ngày này, chàng cuối cùng đã đột phá qua cảnh giới Ngưng Khí, bước chân vào con đường tu tiên chân chính.
''';
}

// ── Settings bottom sheet ─────────────────────────────────────────────────────

class _ReaderSettingsSheet extends StatefulWidget {
  final ReaderSettings settings;
  final ValueChanged<ReaderSettings> onChanged;

  const _ReaderSettingsSheet({required this.settings, required this.onChanged});

  @override
  State<_ReaderSettingsSheet> createState() => _ReaderSettingsSheetState();
}

class _ReaderSettingsSheetState extends State<_ReaderSettingsSheet> {
  late ReaderSettings _s = widget.settings;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.textHint,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Font size
          Text(
            'Cỡ chữ: ${_s.fontSize.toInt()}px',
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          Slider(
            value: _s.fontSize,
            min: 12,
            max: 30,
            divisions: 18,
            activeColor: AppColors.primary,
            inactiveColor: AppColors.surfaceVariant,
            onChanged: (v) {
              setState(() => _s = _s.copyWith(fontSize: v));
              widget.onChanged(_s);
            },
          ),

          // Line height
          Text(
            'Giãn dòng: ${_s.lineHeight.toStringAsFixed(2)}',
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          Slider(
            value: _s.lineHeight,
            min: 1.2,
            max: 3.0,
            divisions: 18,
            activeColor: AppColors.primary,
            inactiveColor: AppColors.surfaceVariant,
            onChanged: (v) {
              setState(() => _s = _s.copyWith(lineHeight: v));
              widget.onChanged(_s);
            },
          ),

          const SizedBox(height: 12),

          // Theme selector
          Text(
            'Giao diện',
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: ReaderTheme.values
                .map(
                  (t) => GestureDetector(
                    onTap: () {
                      setState(() => _s = _s.copyWith(theme: t));
                      widget.onChanged(_s);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 12),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: t.background,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: _s.theme == t
                              ? AppColors.primary
                              : AppColors.divider,
                          width: _s.theme == t ? 2 : 1,
                        ),
                      ),
                      child: Text(
                        t.label,
                        style: TextStyle(
                          color: t.textColor,
                          fontWeight: _s.theme == t
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

// ── Nav button ────────────────────────────────────────────────────────────────

class _NavButton extends StatelessWidget {
  final String label;
  final bool enabled;
  final VoidCallback onTap;
  final bool alignRight;

  const _NavButton({
    required this.label,
    required this.enabled,
    required this.onTap,
    this.alignRight = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Text(
        label,
        style: TextStyle(
          color: enabled ? Colors.white : Colors.white30,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
