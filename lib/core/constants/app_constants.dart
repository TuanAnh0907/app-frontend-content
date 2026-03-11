// lib/core/constants/app_constants.dart
// Hằng số dùng chung trong toàn bộ app:
// URL backend, thời gian timeout, key lưu settings...

/// Hằng số toàn cục của app
abstract class AppConstants {
  // ── API ──────────────────────────────────────────────────────────
  /// Base URL của Laravel backend (thay đổi khi deploy)
  /// Base URL của Laravel backend (Sửa lại port nếu chạy artisan serve)
  static const String baseUrl = 'http://192.168.50.244/api/v1';
  static const int connectTimeout = 10000; // ms
  static const int receiveTimeout = 15000; // ms

  // ── Storage keys ─────────────────────────────────────────────────
  static const String keyAccessToken = 'access_token'; // Token Sanctum
  static const String keyThemeMode = 'theme_mode'; // dark/light
  static const String keyFontSize = 'reader_font_size'; // Cỡ chữ đọc
  static const String keyLineHeight = 'reader_line_height';

  // ── Pagination ───────────────────────────────────────────────────
  static const int defaultPageSize = 20; // Số item mỗi trang

  // ── Reader defaults ───────────────────────────────────────────────
  static const double defaultFontSize = 17.0;
  static const double defaultLineHeight = 1.85;
}
