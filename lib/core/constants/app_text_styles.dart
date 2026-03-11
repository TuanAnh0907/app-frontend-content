// lib/core/constants/app_text_styles.dart
// Định nghĩa các styles chữ dùng trong toàn bộ app.
// Sử dụng google_fonts (Nunito) thay vì font local.
// Tham chiếu màu sắc từ AppColors.

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Text styles dùng thống nhất trong toàn bộ UI
abstract class AppTextStyles {
  // ── Tiêu đề ──────────────────────────────────────────────────────
  static final TextStyle h1 = GoogleFonts.nunito(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    height: 1.3,
  );

  static final TextStyle h2 = GoogleFonts.nunito(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    height: 1.3,
  );

  static final TextStyle h3 = GoogleFonts.nunito(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  // ── Nội dung ─────────────────────────────────────────────────────
  static final TextStyle bodyLarge = GoogleFonts.nunito(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.6,
  );

  static final TextStyle bodyMedium = GoogleFonts.nunito(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.5,
  );

  static final TextStyle bodySmall = GoogleFonts.nunito(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: AppColors.textHint,
  );

  // ── Nhãn / Button ─────────────────────────────────────────────────
  static final TextStyle labelLarge = GoogleFonts.nunito(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    letterSpacing: 0.5,
  );

  // ── Màn đọc truyện (Reader) ───────────────────────────────────────
  static final TextStyle readerDefault = GoogleFonts.nunito(
    fontSize: 17,
    fontWeight: FontWeight.w400,
    color: AppColors.readerText,
    height: 1.85,
  );

  // ── Aliases ngắn gọn (dùng trong các screens) ────────────────────
  static TextStyle get heading1 => h1;

  static TextStyle get heading2 => h2;

  static TextStyle get heading3 => h3;

  static TextStyle get body => bodyLarge;

  static TextStyle get caption => bodySmall;
}
