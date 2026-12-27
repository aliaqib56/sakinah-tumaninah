import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class SanctuaryBackdrop extends StatefulWidget {
  final Widget child;
  const SanctuaryBackdrop({super.key, required this.child});

  @override
  State<SanctuaryBackdrop> createState() => _SanctuaryBackdropState();
}

class _SanctuaryBackdropState extends State<SanctuaryBackdrop>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 24),
  )..repeat();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final disableAnim = MediaQuery.maybeDisableAnimationsOf(context) ?? false;

    return Container(
      decoration: BoxDecoration(
        gradient: isDark
            ? const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppTheme.darkBgDeep,
                  AppTheme.darkBgMid,
                  AppTheme.darkBgDeep,
                ],
              )
            : const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppTheme.lightBg,
                  Color(0xFFEEE6D6),
                  Color(0xFFE3ECE8),
                ],
              ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: disableAnim
                  ? CustomPaint(
                      painter: _ParticlePainter(progress: 0.25, isDark: isDark),
                    )
                  : AnimatedBuilder(
                      animation: _ctrl,
                      builder: (_, __) => CustomPaint(
                        painter: _ParticlePainter(
                          progress: _ctrl.value,
                          isDark: isDark,
                        ),
                      ),
                    ),
            ),
          ),
          widget.child,
        ],
      ),
    );
  }
}

class _ParticlePainter extends CustomPainter {
  final double progress;
  final bool isDark;

  const _ParticlePainter({required this.progress, required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final baseColor = isDark ? AppTheme.gold : AppTheme.lightGold;
    final paint = Paint()..style = PaintingStyle.fill;

    // 22 deterministic calm floating light motes (zero allocations per frame)
    for (var i = 0; i < 22; i++) {
      final seed = i * 1.6180339;
      final x = ((seed * 0.37) % 1.0) * size.width;
      final speed = 0.35 + (i % 4) * 0.14;
      final rawY = (1.0 - ((seed * 0.29 + progress * speed) % 1.0));
      final y = rawY * size.height;
      final twinkle = 0.35 + 0.65 * (0.5 + 0.5 * math.sin((progress * 6.283) + i));
      final radius = 0.9 + (i % 3) * 0.6;
      paint.color = baseColor.withValues(alpha: (isDark ? 0.30 : 0.16) * twinkle);
      canvas.drawCircle(Offset(x, y), radius, paint);
    }

    // Subtle geometric 8-point star watermark in upper corner
    final starPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.9
      ..color = baseColor.withValues(alpha: isDark ? 0.07 : 0.06);
    final center = Offset(size.width * 0.88, size.height * 0.08);
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(progress * math.pi * 0.5);
    const r = 64.0;
    canvas.drawRect(const Rect.fromLTWH(-r, -r, r * 2, r * 2), starPaint);
    canvas.rotate(math.pi / 4);
    canvas.drawRect(const Rect.fromLTWH(-r, -r, r * 2, r * 2), starPaint);
    canvas.drawCircle(Offset.zero, r * 0.72, starPaint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_ParticlePainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.isDark != isDark;
}
