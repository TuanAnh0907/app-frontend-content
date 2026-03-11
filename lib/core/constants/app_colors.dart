// lib/core/constants/app_colors.dart
// Định nghĩa toàn bộ bảng màu của ứng dụng.
// Sử dụng dark theme chủ đạo, hợp với trải nghiệm đọc truyện ban đêm.

import 'package:flutter/material.dart';

/// Bảng màu toàn cục của app - dùng thống nhất trong toàn bộ UI
abstract class AppColors {
  // ── Màu nền ──────────────────────────────────────────────────────
  static const Color background = Color(0xFFF8F9FA); // Màu trắng xám (nền chính)
  static const Color surface = Colors.white; // Card, bottom bar màu trắng
  static const Color surfaceVariant = Color(0xFFF1F3F5); // Input, nền xám nhạt

  // ── Màu chủ đạo ──────────────────────────────────────────────────
  static const Color primary = Color(0xFF1E88E5); // Xanh lam (đọc truyện)
  static const Color primaryDark = Color(0xFF1565C0); // Xanh đậm
  static const Color accent = Color(0xFFFF9800); // Vàng cam - HOT/VIP

  // ── Màu văn bản ──────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF2C3E50); // Đen ám xanh (chữ chính)
  static const Color textSecondary = Color(0xFF6B7280); // Xám (chữ phụ)
  static const Color textHint = Color(0xFF9E9E9E); // Gợi ý / placeholder

  // ── Trạng thái ───────────────────────────────────────────────────
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFF44336);
  static const Color divider = Color(0xFFE5E7EB);

  // ── Màu đọc truyện (Reader) ───────────────────────────────────────
  static const Color readerBg = Color(0xFFF2EFE8); // Nền giấy ngà
  static const Color readerText = Color(0xFF212121); // Chữ đen đọc truyện
}
