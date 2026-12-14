import 'package:flutter/material.dart';
import 'package:liquido/liquido.dart';

import '../utils/liquid_config.dart';

class GlassContainer extends StatelessWidget {
  const GlassContainer({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.margin,
    this.shape,
    this.tint,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final ShapeBorder? shape;
  final Color? tint;

  @override
  Widget build(BuildContext context) {
    final effectiveShape =
        shape ??
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(28));

    final Widget content;
    if (LiquidConfig.enableGlass) {
      content = Glass(
        shape: effectiveShape,
        blurSigma: 18,
        saturationBoost: 1.2,
        contrastBoost: 1.05,
        glassTint: (tint ?? Theme.of(context).colorScheme.primary).withValues(
          alpha: 0.08,
        ),
        boxShadow: BoxShadow(
          color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.12),
          blurRadius: 32,
          offset: const Offset(0, 24),
        ),
        child: Container(
          padding: padding,
          decoration: ShapeDecoration(
            shape: effectiveShape,
            color: Theme.of(
              context,
            ).colorScheme.surface.withValues(alpha: 0.25),
          ),
          child: child,
        ),
      );
    } else {
      content = Container(
        padding: padding,
        decoration: ShapeDecoration(
          shape: effectiveShape,
          color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.4),
          shadows: [
            BoxShadow(
              color: Theme.of(
                context,
              ).colorScheme.shadow.withValues(alpha: 0.08),
              blurRadius: 24,
              offset: const Offset(0, 16),
            ),
          ],
        ),
        child: child,
      );
    }

    if (margin != null) {
      return Padding(padding: margin!, child: content);
    }
    return content;
  }
}
