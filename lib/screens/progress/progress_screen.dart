import 'package:fl_chart/fl_chart.dart' as fl;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../providers/progress_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/progress_bar_widget.dart';

class ProgressScreen extends ConsumerWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(progressProvider);
    final pct = progress.accuracy;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('📊 進捗'),
        backgroundColor: AppColors.white,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: () => _showResetDialog(context, ref),
            child: Text('リセット',
                style: GoogleFonts.notoSansJp(
                    color: AppColors.rose,
                    fontSize: 13,
                    fontWeight: FontWeight.w600)),
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _OverallCard(progress: progress, pct: pct),
          const SizedBox(height: 16),
          _CategoryChart(progress: progress),
          const SizedBox(height: 16),
          _SessionCard(sessions: progress.sessionCount),
        ],
      ),
    );
  }

  void _showResetDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('進捗をリセット',
            style: GoogleFonts.zenMaruGothic(fontWeight: FontWeight.w900)),
        content: Text('すべての記録が削除されます。よろしいですか？',
            style: GoogleFonts.notoSansJp(fontWeight: FontWeight.w400)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('キャンセル')),
          TextButton(
            onPressed: () {
              ref.read(progressProvider.notifier).reset();
              Navigator.pop(context);
            },
            child: Text('リセット',
                style: GoogleFonts.notoSansJp(color: AppColors.rose)),
          ),
        ],
      ),
    );
  }
}

class _OverallCard extends StatelessWidget {
  final StudyProgress progress;
  final double pct;
  const _OverallCard({required this.progress, required this.pct});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
            colors: [AppColors.rose, AppColors.roseLight],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: AppColors.rose.withValues(alpha: 0.3),
              blurRadius: 12,
              offset: const Offset(0, 4))
        ],
      ),
      child: Column(children: [
        Text('総合成績',
            style: GoogleFonts.zenMaruGothic(
                fontSize: 15,
                fontWeight: FontWeight.w900,
                color: AppColors.white)),
        const SizedBox(height: 12),
        Text('${(pct * 100).toStringAsFixed(1)}%',
            style: GoogleFonts.zenMaruGothic(
                fontSize: 52,
                fontWeight: FontWeight.w900,
                color: AppColors.white)),
        const SizedBox(height: 8),
        ProgressBarWidget(
            progress: pct,
            color: AppColors.white.withValues(alpha: 0.8),
            height: 12),
        const SizedBox(height: 12),
        Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
          _Stat('総解答', '${progress.totalAnswered}問', AppColors.white),
          _Stat('正解', '${progress.correctAnswers}問', AppColors.white),
          _Stat('セッション', '${progress.sessionCount}回', AppColors.white),
        ]),
      ]),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _Stat(this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) => Column(children: [
        Text(value,
            style: GoogleFonts.zenMaruGothic(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: color)),
        Text(label,
            style: GoogleFonts.notoSansJp(
                fontSize: 11,
                color: color,
                fontWeight: FontWeight.w500)),
      ]);
}

class _CategoryChart extends StatelessWidget {
  final StudyProgress progress;
  const _CategoryChart({required this.progress});

  @override
  Widget build(BuildContext context) {
    final cats = progress.categoryTotal.keys.toList();
    if (cats.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.roseLight),
        ),
        child: Center(
          child: Text('まだ解答記録がありません',
              style: GoogleFonts.notoSansJp(
                  color: AppColors.textMain, fontWeight: FontWeight.w500)),
        ),
      );
    }

    final colors = [
      AppColors.rose, AppColors.gold, AppColors.lavender, AppColors.mint,
      AppColors.peach, AppColors.sky, AppColors.rose, AppColors.lavender,
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.roseLight, width: 1.2),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('カテゴリ別正解率',
            style: GoogleFonts.zenMaruGothic(
                fontSize: 15,
                fontWeight: FontWeight.w900,
                color: AppColors.dark)),
        const SizedBox(height: 16),
        SizedBox(
          height: 180,
          child: fl.BarChart(fl.BarChartData(
            barGroups: cats.asMap().entries.map((e) {
              final correct = progress.categoryCorrect[e.value] ?? 0;
              final total = progress.categoryTotal[e.value] ?? 1;
              final ratio = correct / total;
              return fl.BarChartGroupData(x: e.key, barRods: [
                fl.BarChartRodData(
                  toY: ratio * 100,
                  color: colors[e.key % colors.length],
                  width: 20,
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(4)),
                )
              ]);
            }).toList(),
            titlesData: fl.FlTitlesData(
              leftTitles: fl.AxisTitles(
                  sideTitles: fl.SideTitles(
                      showTitles: true,
                      reservedSize: 32,
                      getTitlesWidget: (v, _) => Text(
                          '${v.toInt()}%',
                          style: const TextStyle(
                              fontSize: 9, color: AppColors.textMain)))),
              bottomTitles: fl.AxisTitles(
                  sideTitles: fl.SideTitles(
                      showTitles: true,
                      getTitlesWidget: (v, _) {
                        final idx = v.toInt();
                        if (idx < 0 || idx >= cats.length) {
                          return const SizedBox();
                        }
                        final short = cats[idx].length > 4
                            ? cats[idx].substring(0, 4)
                            : cats[idx];
                        return Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(short,
                              style: GoogleFonts.notoSansJp(
                                  fontSize: 9,
                                  color: AppColors.textMain,
                                  fontWeight: FontWeight.w700)),
                        );
                      })),
              topTitles: const fl.AxisTitles(
                  sideTitles: fl.SideTitles(showTitles: false)),
              rightTitles: const fl.AxisTitles(
                  sideTitles: fl.SideTitles(showTitles: false)),
            ),
            borderData: fl.FlBorderData(show: false),
            gridData: fl.FlGridData(
                drawVerticalLine: false,
                getDrawingHorizontalLine: (_) => const fl.FlLine(
                    color: AppColors.roseLight, strokeWidth: 0.5)),
            maxY: 100,
          )),
        ),
        const SizedBox(height: 12),
        ...cats.asMap().entries.map((e) {
          final correct = progress.categoryCorrect[e.value] ?? 0;
          final total = progress.categoryTotal[e.value] ?? 1;
          final ratio = correct / total;
          return Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(children: [
              Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                      color: colors[e.key % colors.length],
                      shape: BoxShape.circle)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(e.value,
                    style: GoogleFonts.notoSansJp(
                        fontSize: 12, color: AppColors.dark,
                        fontWeight: FontWeight.w500)),
              ),
              Text('$correct/$total (${(ratio * 100).toStringAsFixed(0)}%)',
                  style: GoogleFonts.notoSansJp(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: colors[e.key % colors.length])),
            ]),
          );
        }),
      ]),
    );
  }
}

class _SessionCard extends StatelessWidget {
  final int sessions;
  const _SessionCard({required this.sessions});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.mintLight,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.mint, width: 1.2),
        ),
        child: Row(children: [
          const Text('🎯', style: TextStyle(fontSize: 32)),
          const SizedBox(width: 12),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('学習セッション数',
                style: GoogleFonts.zenMaruGothic(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: AppColors.dark)),
            Text('$sessions回チャレンジしました！',
                style: GoogleFonts.notoSansJp(
                    fontSize: 13,
                    color: AppColors.textMain,
                    fontWeight: FontWeight.w500)),
          ]),
        ]),
      );
}
