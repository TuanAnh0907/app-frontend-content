// lib/core/router/app_router.dart
// Cấu hình toàn bộ điều hướng của app bằng go_router.
// Pattern: di chuyển giữa các màn hình qua named routes.

import 'package:go_router/go_router.dart';
import 'package:thien_dao_thu_vien/core/models/chapter.dart';
import 'package:thien_dao_thu_vien/core/models/story.dart';
import 'package:thien_dao_thu_vien/features/auth/presentation/screens/login_screen.dart';
import 'package:thien_dao_thu_vien/features/home/presentation/screens/home_screen.dart';
import 'package:thien_dao_thu_vien/features/reader/presentation/screens/reader_screen.dart';
import 'package:thien_dao_thu_vien/features/splash/presentation/screens/splash_screen.dart';
import 'package:thien_dao_thu_vien/features/story/presentation/screens/story_detail_screen.dart';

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
  initialLocation: AppRoutes.splash,
  debugLogDiagnostics: true,
  routes: [
    // ── Splash ──────────────────────────────────────────────────
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const SplashScreen(),
    ),

    // ── Auth ────────────────────────────────────────────────────
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => const LoginScreen(),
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
        final story = state.extra as Story?;
        final slug = state.pathParameters['slug'] ?? '';
        final fallback = Story(
          id: 0,
          title: slug,
          slug: slug,
          author: '',
          status: StoryStatus.ongoing,
          createdAt: DateTime.now(),
        );
        return StoryDetailScreen(story: story ?? fallback);
      },
    ),

    // ── Reader ──────────────────────────────────────────────────
    // Navigate: context.push('/story/${slug}/chapter/${n}', extra: storyObject)
    GoRoute(
      path: AppRoutes.chapter,
      builder: (context, state) {
        final story = state.extra as Story?;
        final slug = state.pathParameters['slug'] ?? '';
        final chapterNumber =
            int.tryParse(state.pathParameters['number'] ?? '1') ?? 1;

        // Mock chapter — thay bằng load từ Riverpod provider sau
        final mockChapter = Chapter(
          id: chapterNumber,
          storyId: story?.id ?? 0,
          chapterNumber: chapterNumber,
          title: 'Chương $chapterNumber',
          content: '', // ReaderScreen dùng built-in mock content khi rỗng
          wordCount: 2500,
          createdAt: DateTime.now(),
          prevChapter: chapterNumber > 1
              ? ChapterMeta(
                  id: chapterNumber - 1,
                  chapterNumber: chapterNumber - 1,
                  title: 'Chương ${chapterNumber - 1}',
                  createdAt: DateTime.now(),
                )
              : null,
          nextChapter: ChapterMeta(
            id: chapterNumber + 1,
            chapterNumber: chapterNumber + 1,
            title: 'Chương ${chapterNumber + 1}',
            createdAt: DateTime.now(),
          ),
        );

        final fallbackStory = Story(
          id: 0,
          title: slug,
          slug: slug,
          author: '',
          status: StoryStatus.ongoing,
          createdAt: DateTime.now(),
        );

        return ReaderScreen(
          story: story ?? fallbackStory,
          chapter: mockChapter,
        );
      },
    ),
  ],
);
