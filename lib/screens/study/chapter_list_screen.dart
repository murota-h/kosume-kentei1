import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/chapters_data.dart';
import '../../theme/app_theme.dart';

class ChapterListScreen extends StatelessWidget {
  const ChapterListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('📖 学習コンテンツ'),
        backgroundColor: AppColors.white,
        elevation: 0,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: chaptersData.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final ch = chaptersData[i];
          return _ChapterCard(
            chapter: ch.number,
            emoji: ch.emoji,
            title: ch.title,
            description: ch.description,
            onTap: () => context.push('/study/chapter/$i'),
          );
        },
      ),
    );
  }
}

class _ChapterCard extends StatelessWidget {
  final int chapter;
  final String emoji;
  final String title;
  final String description;
  final VoidCallback onTap;

  const _ChapterCard({
    required this.chapter,
    required this.emoji,
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = [
      AppColors.rose, AppColors.gold, AppColors.lavender, AppColors.mint,
      AppColors.peach, AppColors.sky, AppColors.rose, AppColors.mint,
    ];
    final color = colors[(chapter - 1) % colors.length];

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.4), width: 1.2),
          boxShadow: [
            BoxShadow(
                color: color.withValues(alpha: 0.15),
                blurRadius: 8,
                offset: const Offset(0, 3))
          ],
        ),
        child: Row(children: [
          Container(
            width: 52,
            height: 52,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(emoji, style: const TextStyle(fontSize: 28)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('第$chapter章',
                  style: GoogleFonts.notoSansJp(
                      fontSize: 11,
                      color: color,
                      fontWeight: FontWeight.w700)),
              Text(title,
                  style: GoogleFonts.zenMaruGothic(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      color: AppColors.dark)),
              Text(description,
                  style: GoogleFonts.notoSansJp(
                      fontSize: 12,
                      color: AppColors.textMain,
                      fontWeight: FontWeight.w500)),
            ]),
          ),
          Icon(Icons.arrow_forward_ios, size: 16, color: color),
        ]),
      ),
    );
  }
}
