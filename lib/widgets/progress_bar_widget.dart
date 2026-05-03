import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ProgressBarWidget extends StatelessWidget {
  final double progress; // 0.0 〜 1.0
  final Color? color;
  final double height;

  const ProgressBarWidget({
    super.key,
    required this.progress,
    this.color,
    this.height = 10,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(height / 2),
      child: LinearProgressIndicator(
        value: progress.clamp(0.0, 1.0),
        minHeight: height,
        backgroundColor: AppColors.roseLight.withValues(alpha: 0.3),
        valueColor: AlwaysStoppedAnimation<Color>(
            color ?? AppColors.rose),
      ),
    );
  }
}
