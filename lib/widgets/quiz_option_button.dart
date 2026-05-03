import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'package:google_fonts/google_fonts.dart';

class QuizOptionButton extends StatelessWidget {
  final String label;
  final String text;
  final bool isSelected;
  final bool isCorrect;
  final bool isWrong;
  final bool isAnswered;
  final VoidCallback? onTap;

  const QuizOptionButton({
    super.key,
    required this.label,
    required this.text,
    required this.isSelected,
    required this.isCorrect,
    required this.isWrong,
    required this.isAnswered,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color bg = AppColors.white;
    Color border = AppColors.roseLight;
    Color textColor = AppColors.textMain;
    IconData? icon;

    if (isAnswered) {
      if (isCorrect) {
        bg = const Color(0xFFE8F8EE);
        border = AppColors.mint;
        textColor = const Color(0xFF2E7D52);
        icon = Icons.check_circle;
      } else if (isWrong) {
        bg = const Color(0xFFFFEEEE);
        border = const Color(0xFFFF4444);
        textColor = const Color(0xFFCC2222);
        icon = Icons.cancel;
      }
    }

    return GestureDetector(
      onTap: isAnswered ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.symmetric(vertical: 5),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: border, width: isSelected ? 2.0 : 1.2),
          boxShadow: [
            BoxShadow(
              color: border.withValues(alpha: 0.2),
              blurRadius: 6,
              offset: const Offset(0, 2),
            )
          ],
        ),
        child: Row(children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: border.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Text(label,
                style: GoogleFonts.zenMaruGothic(
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                    color: border)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(text,
                style: GoogleFonts.notoSansJp(
                    fontSize: 14,
                    height: 1.6,
                    color: textColor,
                    fontWeight: FontWeight.w400)),
          ),
          if (icon != null) ...[
            const SizedBox(width: 8),
            Icon(icon, color: border, size: 22),
          ],
        ]),
      ),
    );
  }
}
