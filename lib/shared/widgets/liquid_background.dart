import 'package:flutter/material.dart';
import 'package:liquido/liquido.dart';

import '../utils/liquid_config.dart';

class LiquidBackground extends StatelessWidget {
  const LiquidBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            colors.surface.withValues(alpha: 0.92),
            colors.surfaceContainerHighest.withValues(alpha: 0.75),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: const [
          _Blob(
            alignment: Alignment(-1.1, -0.9),
            tint: Color(0xFFB0C5FF),
            size: 320,
          ),
          _Blob(
            alignment: Alignment(1.0, -0.2),
            tint: Color(0xFF94E2FF),
            size: 240,
          ),
          _Blob(
            alignment: Alignment(-0.8, 1.1),
            tint: Color(0xFFE3A5FF),
            size: 280,
          ),
        ],
      ),
    );
  }
}

class _Blob extends StatelessWidget {
  const _Blob({
    required this.alignment,
    required this.tint,
    required this.size,
  });

  final Alignment alignment;
  final Color tint;
  final double size;

  @override
  Widget build(BuildContext context) {
    final child = LiquidConfig.enableGlass
        ? Glass(
            blurSigma: 22,
            glassTint: tint.withValues(alpha: 0.35),
            saturationBoost: 1.3,
            boxShadow: BoxShadow(
              color: tint.withValues(alpha: 0.25),
              blurRadius: 60,
              spreadRadius: 16,
            ),
            shape: const CircleBorder(),
            child: SizedBox(width: size, height: size),
          )
        : Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  tint.withValues(alpha: 0.45),
                  tint.withValues(alpha: 0.05),
                ],
              ),
            ),
          );

    return Align(alignment: alignment, child: child);
  }
}
