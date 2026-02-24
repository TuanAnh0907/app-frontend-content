// lib/core/constants/app_colors.dart
// Định nghĩa toàn bộ bảng màu của ứng dụng.
// Sử dụng dark theme chủ đạo, hợp với trải nghiệm đọc truyện ban đêm.

import 'package:flutter/material.dart';

/// Bảng màu toàn cục của app - dùng thống nhất trong toàn bộ UI
abstract class AppColors {
  // ── Màu nền ──────────────────────────────────────────────────────
  static const Color background = Color(0xFF0F0F1A); // Nền tối chính
  static const Color surface = Color(0xFF1A1A2E); // Card, bottom bar
  static const Color surfaceVariant = Color(0xFF252540); // Input, chip

  // ── Màu chủ đạo ──────────────────────────────────────────────────
  static const Color primary = Color(0xFFB39DDB); // Tím nhạt (tiên hiệp)
  static const Color primaryDark = Color(0xFF7E57C2); // Tím đậm
  static const Color accent = Color(0xFFFFD54F); // Vàng - nhãn HOT/VIP

  // ── Màu văn bản ──────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFFECEFF1); // Trắng nhạt
  static const Color textSecondary = Color(0xFF90A4AE); // Xám nhạt
  static const Color textHint = Color(0xFF546E7A); // Gợi ý / placeholder

  // ── Trạng thái ───────────────────────────────────────────────────
  static const Color success = Color(0xFF66BB6A);
  static const Color error = Color(0xFFEF5350);
  static const Color divider = Color(0xFF2A2A45);

  // ── Màu đọc truyện (Reader) ───────────────────────────────────────
  static const Color readerBg = Color(0xFF121212); // Nền đọc tối
  static const Color readerText = Color(0xFFDDDDDD); // Chữ đọc
}
