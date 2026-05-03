import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../providers/progress_provider.dart';
import '../widgets/sparkle_background.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});
  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _bounceCtrl;
  late final Animation<double> _bounceAnim;

  @override
  void initState() {
    super.initState();
    _bounceCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _bounceAnim = Tween<double>(begin: 0, end: -12).animate(
      CurvedAnimation(parent: _bounceCtrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _bounceCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = ref.watch(progressProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SparkleBackground(
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: _header()),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childAspectRatio: 1.0,
                  ),
                  delegate: SliverChildListDelegate([
                    _MenuCard(
                      emoji: '📖',
                      title: '学習',
                      subtitle: '8章解説',
                      color: AppColors.rosePale,
                      borderColor: AppColors.rose,
                      onTap: () => context.push('/study'),
                    ),
                    _MenuCard(
                      emoji: '✏️',
                      title: '問題集',
                      subtitle: '110問',
                      color: AppColors.goldLight,
                      borderColor: AppColors.gold,
                      onTap: () => context.push('/quiz/setup'),
                    ),
                    _MenuCard(
                      emoji: '📚',
                      title: '用語集',
                      subtitle: '110語',
                      color: AppColors.lavenderLight,
                      borderColor: AppColors.lavender,
                      onTap: () => context.push('/glossary'),
                    ),
                    _MenuCard(
                      emoji: '📊',
                      title: '進捗',
                      subtitle: '記録',
                      color: AppColors.mintLight,
                      borderColor: AppColors.mint,
                      onTap: () => context.push('/progress'),
                    ),
                  ]),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: _StatsCard(progress: progress),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.rose, AppColors.roseLight, AppColors.rosePale],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(children: [
        AnimatedBuilder(
          animation: _bounceAnim,
          builder: (_, __) => Transform.translate(
            offset: Offset(0, _bounceAnim.value),
            child: const Text('💄', style: TextStyle(fontSize: 56)),
          ),
        ),
        const SizedBox(height: 8),
        Text('コスメ検定 1級',
            style: GoogleFonts.zenMaruGothic(
                fontSize: 26,
                fontWeight: FontWeight.w900,
                color: AppColors.white)),
        Text('完全対策アプリ ✨',
            style: GoogleFonts.notoSansJp(
                fontSize: 13,
                color: AppColors.white,
                fontWeight: FontWeight.w500)),
      ]),
    );
  }
}

class _MenuCard extends StatefulWidget {
  final String emoji;
  final String title;
  final String subtitle;
  final Color color;
  final Color borderColor;
  final VoidCallback onTap;

  const _MenuCard({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.borderColor,
    required this.onTap,
  });

  @override
  State<_MenuCard> createState() => _MenuCardState();
}

class _MenuCardState extends State<_MenuCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        transform: Matrix4.translationValues(0, _pressed ? 0 : -4, 0),
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: widget.borderColor, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: widget.borderColor.withValues(alpha: _pressed ? 0.1 : 0.25),
              blurRadius: _pressed ? 4 : 12,
              offset: Offset(0, _pressed ? 2 : 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(widget.emoji, style: const TextStyle(fontSize: 40)),
            const SizedBox(height: 8),
            Text(widget.title,
                style: GoogleFonts.zenMaruGothic(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: AppColors.dark)),
            Text(widget.subtitle,
                style: GoogleFonts.notoSansJp(
                    fontSize: 12,
                    color: AppColors.dark.withValues(alpha: 0.85),
                    fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}

class _StatsCard extends StatelessWidget {
  final StudyProgress progress;
  const _StatsCard({required this.progress});

  @override
  Widget build(BuildContext context) {
    final pct = (progress.accuracy * 100).toStringAsFixed(1);
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.roseLight, width: 1.2),
        boxShadow: [
          BoxShadow(
              color: AppColors.rose.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 4))
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('📈 学習進捗サマリー',
            style: GoogleFonts.zenMaruGothic(
                fontSize: 15,
                fontWeight: FontWeight.w900,
                color: AppColors.dark)),
        const SizedBox(height: 12),
        Row(children: [
          _StatItem('総解答数', '${progress.totalAnswered}問', AppColors.rose),
          _StatItem('正解数', '${progress.correctAnswers}問', AppColors.mint),
          _StatItem('正解率', '$pct%', AppColors.gold),
          _StatItem('セッション', '${progress.sessionCount}回', AppColors.lavender),
        ]),
      ]),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _StatItem(this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(children: [
        Text(value,
            style: GoogleFonts.zenMaruGothic(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: color)),
        Text(label,
            style: GoogleFonts.notoSansJp(
                fontSize: 10,
                color: AppColors.textMain,
                fontWeight: FontWeight.w500)),
      ]),
    );
  }
}
