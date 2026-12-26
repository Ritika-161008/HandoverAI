import 'dart:math' as math;

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_theme.dart';

/// Official tagline for HandoverAI.
const String kBrandTagline = 'Never Lose What Matters Between Shifts.';

/// Vector-based Continuous Loop symbol representing outgoing and incoming shifts
/// interlocking seamlessly so nothing gets lost between services.
///
/// Two balanced, flowing open-loop strokes:
/// - Outgoing stroke in Burnt Terracotta (#B8795B)
/// - Incoming stroke in Muted Sage (#7D8B70)
class ContinuousLoopMark extends StatelessWidget {
  const ContinuousLoopMark({
    super.key,
    this.size = 32,
    this.terracottaColor = AppColors.burntTerracotta,
    this.sageColor = AppColors.mutedSage,
  });

  final double size;
  final Color terracottaColor;
  final Color sageColor;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'HandoverAI continuous loop mark',
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          painter: _ContinuousLoopPainter(
            terracottaColor: terracottaColor,
            sageColor: sageColor,
          ),
        ),
      ),
    );
  }
}

class _ContinuousLoopPainter extends CustomPainter {
  const _ContinuousLoopPainter({
    required this.terracottaColor,
    required this.sageColor,
  });

  final Color terracottaColor;
  final Color sageColor;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.shortestSide / 100.0;
    final offsetX = (size.width - 100.0 * s) / 2.0;
    final offsetY = (size.height - 100.0 * s) / 2.0;

    canvas.save();
    canvas.translate(offsetX, offsetY);
    canvas.scale(s);

    // Slight dynamic tilt around the center for calm forward continuity.
    canvas.translate(50, 50);
    canvas.rotate(-20 * math.pi / 180);
    canvas.translate(-50, -50);

    final strokeWidth = size.shortestSide <= 22 ? 12.0 : 10.0;

    final terracottaPaint = Paint()
      ..color = terracottaColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final sagePaint = Paint()
      ..color = sageColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Two 180°-symmetric interlocking arcs (non-colliding, seamless handoff).
    final outgoingRect = Rect.fromCircle(
      center: const Offset(38, 50),
      radius: 21,
    );
    final incomingRect = Rect.fromCircle(
      center: const Offset(62, 50),
      radius: 21,
    );

    const sweep = 222 * math.pi / 180;
    canvas.drawArc(
      outgoingRect,
      125 * math.pi / 180,
      sweep,
      false,
      terracottaPaint,
    );
    canvas.drawArc(incomingRect, 305 * math.pi / 180, sweep, false, sagePaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _ContinuousLoopPainter oldDelegate) {
    return oldDelegate.terracottaColor != terracottaColor ||
        oldDelegate.sageColor != sageColor;
  }
}

/// Compact standalone rounded-square app icon containing the continuous loop.
class BrandAppIcon extends StatelessWidget {
  const BrandAppIcon({
    super.key,
    this.size = 38,
    this.onDark = false,
  });

  final double size;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final palette = AppThemePalette.of(context);
    final isDark = colors.brightness == Brightness.dark;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: onDark
            ? AppColors.softWhite.withValues(alpha: 0.08)
            : isDark
            ? palette.surfaceMuted
            : AppColors.deepEspresso,
        borderRadius: BorderRadius.circular(size * 0.28),
        border: onDark
            ? Border.all(color: AppColors.warmIvory.withValues(alpha: 0.14))
            : null,
      ),
      child: Center(
        child: ContinuousLoopMark(size: size * 0.72),
      ),
    );
  }
}

/// Official HandoverAI brand lockup: Continuous-loop mark + serif wordmark.
///
/// Wordmark rules:
/// - "Handover" in Deep Espresso (#342820) on light surfaces
///   (Warm Ivory #F7F1E8 on dark surfaces for accessible contrast)
/// - "AI" in Burnt Terracotta (#B8795B)
class BrandMark extends StatelessWidget {
  const BrandMark({
    super.key,
    this.showSubtitle = false,
    this.compact = false,
    this.onDark = false,
    this.showTagline = false,
  });

  final bool showSubtitle;
  final bool compact;
  final bool onDark;
  final bool showTagline;

  @override
  Widget build(BuildContext context) {
    final iconSize = compact ? 32.0 : 38.0;
    final wordmarkSize = compact ? 18.0 : 20.0;
    final colors = Theme.of(context).colorScheme;
    final isDark = colors.brightness == Brightness.dark;
    final handoverColor = onDark ? AppColors.warmIvory : colors.onSurface;
    final subtitleColor = onDark
        ? AppColors.warmIvory.withValues(alpha: 0.68)
        : colors.onSurfaceVariant;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        BrandAppIcon(size: iconSize, onDark: onDark),
        SizedBox(width: compact ? 10 : 12),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              RichText(
                overflow: TextOverflow.ellipsis,
                text: TextSpan(
                  style: GoogleFonts.fraunces(
                    fontSize: wordmarkSize,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.35,
                    height: 1.1,
                  ),
                  children: [
                    TextSpan(
                      text: 'Handover',
                      style: TextStyle(color: handoverColor),
                    ),
                    TextSpan(
                      text: 'AI',
                      style: TextStyle(
                        color: isDark
                            ? AppColors.dustyPeach
                            : AppColors.burntTerracotta,
                      ),
                    ),
                  ],
                ),
              ),
              if (showSubtitle) ...[
                const SizedBox(height: 2),
                Text(
                  'The Daily Brew',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: subtitleColor,
                    fontSize: 12,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
              if (showTagline) ...[
                const SizedBox(height: 2),
                Text(
                  kBrandTagline,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: subtitleColor,
                    fontSize: 11.5,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
