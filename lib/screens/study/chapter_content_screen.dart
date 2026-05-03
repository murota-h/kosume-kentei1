import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/chapters_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/content_block_widget.dart';

class ChapterContentScreen extends StatelessWidget {
  final int chapterIndex;
  const ChapterContentScreen({super.key, required this.chapterIndex});

  @override
  Widget build(BuildContext context) {
    final ch = chaptersData[chapterIndex];
    final blocks = ch.contentBuilder();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('${ch.emoji} 第${ch.number}章'),
        backgroundColor: AppColors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          _ChapterHeader(ch: ch),
          const SizedBox(height: 16),
          ...blocks.map((b) => ContentBlockWidget(block: b)),
        ],
      ),
    );
  }
}

class _ChapterHeader extends StatelessWidget {
  final dynamic ch;
  const _ChapterHeader({required this.ch});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.rose, AppColors.roseLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(children: [
        Text(ch.emoji, style: const TextStyle(fontSize: 44)),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('第${ch.number}章',
                style: GoogleFonts.notoSansJp(
                    fontSize: 12,
                    color: AppColors.white,
                    fontWeight: FontWeight.w500)),
            Text(ch.title,
                style: GoogleFonts.zenMaruGothic(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: AppColors.white)),
            Text(ch.description,
                style: GoogleFonts.notoSansJp(
                    fontSize: 12,
                    color: AppColors.white,
                    fontWeight: FontWeight.w400)),
          ]),
        ),
      ]),
    );
  }
}
