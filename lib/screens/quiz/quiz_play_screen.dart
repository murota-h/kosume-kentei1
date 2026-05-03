import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../providers/quiz_provider.dart';
import '../../providers/progress_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/quiz_option_button.dart';
import '../../widgets/progress_bar_widget.dart';

class QuizPlayScreen extends ConsumerWidget {
  const QuizPlayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(quizProvider);

    if (state.status == QuizStatus.finished) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) context.pushReplacement('/quiz/result');
      });
      return const Scaffold(
          backgroundColor: AppColors.background,
          body: Center(child: CircularProgressIndicator()));
    }

    if (state.questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('問題')),
        body: const Center(child: Text('問題がありません')),
      );
    }

    final q = state.current!;
    final answered = state.currentAnswer != null;
    final labels = ['A', 'B', 'C', 'D'];
    final progress = (state.currentIndex + 1) / state.total;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('${state.currentIndex + 1} / ${state.total}問'),
        backgroundColor: AppColors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          TextButton(
            onPressed: () {
              ref.read(quizProvider.notifier).reset();
              context.pop();
            },
            child: Text('終了',
                style: GoogleFonts.notoSansJp(
                    color: AppColors.rose, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ProgressBarWidget(progress: progress),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            child: Column(children: [
              _QuestionCard(question: q.question, category: q.category),
              const SizedBox(height: 16),
              ...List.generate(q.options.length, (i) {
                return QuizOptionButton(
                  label: labels[i],
                  text: q.options[i],
                  isSelected: state.currentAnswer == i,
                  isCorrect: answered && i == q.correctIndex,
                  isWrong: answered &&
                      state.currentAnswer == i &&
                      i != q.correctIndex,
                  isAnswered: answered,
                  onTap: () {
                    ref.read(quizProvider.notifier).answer(i);
                    ref
                        .read(progressProvider.notifier)
                        .recordAnswer(q.category, i == q.correctIndex);
                  },
                );
              }),
              if (answered) ...[
                const SizedBox(height: 16),
                _ExplanationCard(explanation: q.explanation,
                    isCorrect: state.currentAnswer == q.correctIndex),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => ref.read(quizProvider.notifier).next(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.rose,
                      foregroundColor: AppColors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                    child: Text(
                        state.isLastQuestion ? '結果を見る' : '次の問題へ',
                        style: GoogleFonts.zenMaruGothic(
                            fontSize: 16, fontWeight: FontWeight.w900)),
                  ),
                ),
              ],
            ]),
          ),
        ),
      ]),
    );
  }
}

class _QuestionCard extends StatelessWidget {
  final String question;
  final String category;
  const _QuestionCard({required this.question, required this.category});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.white, AppColors.rosePale],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.roseLight, width: 1.2),
        boxShadow: [
          BoxShadow(
              color: AppColors.rose.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 3))
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.rose.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(category,
              style: GoogleFonts.notoSansJp(
                  fontSize: 11,
                  color: AppColors.rose,
                  fontWeight: FontWeight.w700)),
        ),
        const SizedBox(height: 12),
        Text(question,
            style: GoogleFonts.notoSansJp(
                fontSize: 15.5,
                height: 1.8,
                color: AppColors.dark,
                fontWeight: FontWeight.w700)),
      ]),
    );
  }
}

class _ExplanationCard extends StatelessWidget {
  final String explanation;
  final bool isCorrect;
  const _ExplanationCard(
      {required this.explanation, required this.isCorrect});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isCorrect
            ? AppColors.mintLight
            : const Color(0xFFFFEEEE),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
            color: isCorrect ? AppColors.mint : const Color(0xFFFF4444),
            width: 1.2),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text(isCorrect ? '✅ 正解！' : '❌ 不正解',
              style: GoogleFonts.zenMaruGothic(
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                  color: isCorrect
                      ? const Color(0xFF2E7D52)
                      : const Color(0xFFCC2222))),
        ]),
        const SizedBox(height: 8),
        Text('📝 解説',
            style: GoogleFonts.zenMaruGothic(
                fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.dark)),
        const SizedBox(height: 4),
        Text(explanation,
            style: GoogleFonts.notoSansJp(
                fontSize: 13.5,
                height: 1.8,
                color: AppColors.dark,
                fontWeight: FontWeight.w400)),
      ]),
    );
  }
}
