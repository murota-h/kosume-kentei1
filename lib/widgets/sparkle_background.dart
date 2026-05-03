import 'dart:math';
import 'package:flutter/material.dart';

class SparkleBackground extends StatefulWidget {
  final Widget child;
  const SparkleBackground({super.key, required this.child});

  @override
  State<SparkleBackground> createState() => _SparkleBackgroundState();
}

class _SparkleBackgroundState extends State<SparkleBackground>
    with TickerProviderStateMixin {
  late final AnimationController _ctrl;
  final _rng = Random();
  final List<_Sparkle> _sparkles = [];

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
    for (int i = 0; i < 18; i++) {
      _sparkles.add(_Sparkle(
        x: _rng.nextDouble(),
        y: _rng.nextDouble(),
        size: 8 + _rng.nextDouble() * 14,
        phase: _rng.nextDouble(),
        emoji: ['✨', '⭐', '💫', '🌸', '💖', '🌺', '💝', '🦋', '🌷'][_rng.nextInt(9)],
      ));
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (context, _) => Stack(
        children: [
          widget.child,
          ...(_sparkles.map((s) {
            final t = (_ctrl.value + s.phase) % 1.0;
            final opacity = (sin(t * pi)).clamp(0.0, 1.0);
            return Positioned(
              left: s.x * MediaQuery.of(context).size.width,
              top: s.y * MediaQuery.of(context).size.height,
              child: Opacity(
                opacity: opacity * 0.6,
                child: Text(s.emoji,
                    style: TextStyle(fontSize: s.size, height: 1)),
              ),
            );
          })),
        ],
      ),
    );
  }
}

class _Sparkle {
  final double x, y, size, phase;
  final String emoji;
  _Sparkle(
      {required this.x,
      required this.y,
      required this.size,
      required this.phase,
      required this.emoji});
}
