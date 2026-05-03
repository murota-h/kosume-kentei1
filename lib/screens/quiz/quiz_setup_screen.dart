import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../providers/quiz_provider.dart';
import '../../providers/progress_provider.dart';
import '../../theme/app_theme.dart';

class QuizSetupScreen extends ConsumerWidget {
  const QuizSetupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('✏️ 問題集'),
        backgroundColor: AppColors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                  colors: [AppColors.goldLight, AppColors.rosePale],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.gold.withValues(alpha: 0.4)),
            ),
            child: Column(children: [
              const Text('✏️', style: TextStyle(fontSize: 48)),
              const SizedBox(height: 8),
              Text('問題数を選んでください',
                  style: GoogleFonts.zenMaruGothic(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      color: AppColors.dark)),
              const SizedBox(height: 4),
              Text('全110問からランダム出題',
                  style: GoogleFonts.notoSansJp(
                      fontSize: 13,
                      color: AppColors.textMain,
                      fontWeight: FontWeight.w500)),
            ]),
          ),
          const SizedBox(height: 32),
          ...[5, 10, 20].map((n) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _CountButton(
                  count: n,
                  onTap: () {
                    ref.read(quizProvider.notifier).startQuiz(n);
                    ref.read(progressProvider.notifier).incrementSession();
                    context.push('/quiz/play');
                  },
                ),
              )),
        ]),
      ),
    );
  }
}

class _CountButton extends StatelessWidget {
  final int count;
  final VoidCallback onTap;
  const _CountButton({required this.count, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = {5: AppColors.mint, 10: AppColors.gold, 20: AppColors.rose};
    final color = colors[count] ?? AppColors.rose;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color, width: 1.5),
        ),
        child: Column(children: [
          Text('$count問',
              style: GoogleFonts.zenMaruGothic(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  color: color)),
          Text(count == 5 ? 'お試し' : count == 10 ? 'スタンダード' : 'チャレンジ',
              style: GoogleFonts.notoSansJp(
                  fontSize: 13,
                  color: AppColors.textMain,
                  fontWeight: FontWeight.w500)),
        ]),
      ),
    );
  }
}
