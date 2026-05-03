import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'theme/app_theme.dart';
import 'screens/home_screen.dart';
import 'screens/study/chapter_list_screen.dart';
import 'screens/study/chapter_content_screen.dart';
import 'screens/quiz/quiz_setup_screen.dart';
import 'screens/quiz/quiz_play_screen.dart';
import 'screens/quiz/quiz_result_screen.dart';
import 'screens/glossary/glossary_screen.dart';
import 'screens/progress/progress_screen.dart';

final _router = GoRouter(routes: [
  GoRoute(path: '/', builder: (_, __) => const HomeScreen()),
  GoRoute(path: '/study', builder: (_, __) => const ChapterListScreen()),
  GoRoute(
    path: '/study/chapter/:index',
    builder: (_, state) {
      final idx = int.tryParse(state.pathParameters['index'] ?? '0') ?? 0;
      return ChapterContentScreen(chapterIndex: idx);
    },
  ),
  GoRoute(path: '/quiz/setup', builder: (_, __) => const QuizSetupScreen()),
  GoRoute(path: '/quiz/play', builder: (_, __) => const QuizPlayScreen()),
  GoRoute(path: '/quiz/result', builder: (_, __) => const QuizResultScreen()),
  GoRoute(path: '/glossary', builder: (_, __) => const GlossaryScreen()),
  GoRoute(path: '/progress', builder: (_, __) => const ProgressScreen()),
]);

class CosmeApp extends StatelessWidget {
  const CosmeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'コスメ検定1級',
      theme: AppTheme.theme,
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
    );
  }
}
