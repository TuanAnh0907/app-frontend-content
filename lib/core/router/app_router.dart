// lib/core/router/app_router.dart
// Cấu hình toàn bộ điều hướng của app bằng go_router.
// Pattern: di chuyển giữa các màn hình qua named routes.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:app_doctruyen/core/models/chapter.dart';
import 'package:app_doctruyen/core/models/story.dart';
import 'package:app_doctruyen/features/auth/presentation/screens/login_screen.dart';
import 'package:app_doctruyen/features/home/presentation/screens/home_screen.dart';
import 'package:app_doctruyen/features/reader/presentation/screens/reader_screen.dart';
import 'package:app_doctruyen/features/splash/presentation/screens/splash_screen.dart';
import 'package:app_doctruyen/features/story/presentation/screens/story_detail_screen.dart';

/// Tên các route — dùng để navigate thay vì string cứng
abstract class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String home = '/home';
  static const String story = '/story/:slug';
  static const String chapter = '/story/:slug/chapter/:number';
  static const String library = '/library';
  static const String discover = '/discover';
  static const String profile = '/profile';
}

/// GoRouter instance dùng cho toàn bộ app
final appRouter = GoRouter(
  initialLocation: AppRoutes.home,
  debugLogDiagnostics: true,
  routes: [
    // ── Splash ──────────────────────────────────────────────────
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const Scaffold(), // const SplashScreen(),
    ),

    // ── Auth ────────────────────────────────────────────────────
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => const Scaffold(), // const LoginScreen(),
    ),

    // ── Home ────────────────────────────────────────────────────
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) => const HomeScreen(),
    ),

    // ── Story Detail ────────────────────────────────────────────
    // Navigate: context.push('/story/${slug}', extra: storyObject)
    GoRoute(
      path: AppRoutes.story,
      builder: (context, state) {
        return const Scaffold(); // StoryDetailScreen(story: story ?? fallback);
      },
    ),

    // ── Reader ──────────────────────────────────────────────────
    // Navigate: context.push('/story/${slug}/chapter/${n}', extra: storyObject)
    GoRoute(
      path: AppRoutes.chapter,
      builder: (context, state) {
        return const Scaffold(); // ReaderScreen(story: story ?? fallbackStory, chapter: mockChapter);
      },
    ),
  ],
);
