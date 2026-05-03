import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../providers/quiz_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/progress_bar_widget.dart';

class QuizResultScreen extends ConsumerWidget {
  const QuizResultScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(quizProvider);
    final score = state.score;
    final total = state.total;
    final pct = total == 0 ? 0.0 : score / total;

    final (emoji, message, color) = switch (pct) {
      >= 0.9 => ('🏆', '満点に近い！素晴らしい！', AppColors.gold),
      >= 0.7 => ('🌸', 'よくできました！', AppColors.rose),
      >= 0.5 => ('💪', 'もう少し！頑張れ！', AppColors.lavender),
      _ => ('📚', '復習しましょう！', AppColors.mint),
    };

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(children: [
            const SizedBox(height: 24),
            Text(emoji, style: const TextStyle(fontSize: 72)),
            const SizedBox(height: 12),
            Text(message,
                style: GoogleFonts.zenMaruGothic(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: color)),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: color.withValues(alpha: 0.4), width: 1.5),
                boxShadow: [
                  BoxShadow(
                      color: color.withValues(alpha: 0.15),
                      blurRadius: 12,
                      offset: const Offset(0, 4))
                ],
              ),
              child: Column(children: [
                Text('$score / $total 問正解',
                    style: GoogleFonts.zenMaruGothic(
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                        color: AppColors.dark)),
                const SizedBox(height: 16),
                ProgressBarWidget(
                    progress: pct, color: color, height: 14),
                const SizedBox(height: 8),
                Text('${(pct * 100).toStringAsFixed(1)}%',
                    style: GoogleFonts.zenMaruGothic(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: color)),
              ]),
            ),
            const SizedBox(height: 32),
            if (state.questions.isNotEmpty) ...[
              Text('問題別結果',
                  style: GoogleFonts.zenMaruGothic(
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                      color: AppColors.dark)),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  itemCount: state.questions.length,
                  itemBuilder: (context, i) {
                    final correct =
                        i < state.answers.length &&
                        state.answers[i] == state.questions[i].correctIndex;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(children: [
                        Text(correct ? '✅' : '❌',
                            style: const TextStyle(fontSize: 16)),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            state.questions[i].question.length > 40
                                ? '${state.questions[i].question.substring(0, 40)}…'
                                : state.questions[i].question,
                            style: GoogleFonts.notoSansJp(
                                fontSize: 12.5,
                                color: AppColors.dark,
                                fontWeight: FontWeight.w500),
                          ),
                        ),
                      ]),
                    );
                  },
                ),
              ),
            ],
            const SizedBox(height: 16),
            Row(children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    ref.read(quizProvider.notifier).reset();
                    context.go('/quiz/setup');
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.rose),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text('もう一度',
                      style: GoogleFonts.zenMaruGothic(
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                          color: AppColors.rose)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    ref.read(quizProvider.notifier).reset();
                    context.go('/');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.rose,
                    foregroundColor: AppColors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text('ホームへ',
                      style: GoogleFonts.zenMaruGothic(
                          fontSize: 15,
                          fontWeight: FontWeight.w900)),
                ),
              ),
            ]),
          ]),
        ),
      ),
    );
  }
}
