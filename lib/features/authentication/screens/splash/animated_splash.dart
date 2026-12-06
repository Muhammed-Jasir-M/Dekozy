import 'dart:math' as math;
import 'package:aurakart/data/repositories/authentication/authentication_repository.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class AnimatedSplashScreen extends StatefulWidget {
  const AnimatedSplashScreen({super.key});

  @override
  State<AnimatedSplashScreen> createState() => _AnimatedSplashScreenState();
}

class _AnimatedSplashScreenState extends State<AnimatedSplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2150),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          AuthenticationRepository.instance.screenRedirect();
        }
      });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final targetBg = dark ? const Color(0xFF18181B) : const Color(0xFFFFFFFF);
    final logoAsset = dark
        ? 'assets/logos/dekozy-logo-black-bg.png'
        : 'assets/logos/dekozy-logo-white-bg.png';

    return Scaffold(
      backgroundColor: AColors.primary,
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final t = _controller.value;

          // Phase 1 (0.00 -> 0.33): Star drops from top to center with bounce
          final dropT = (t / 0.33).clamp(0.0, 1.0);
          final dropCurve = Curves.bounceOut.transform(dropT);

          // Phase 2 (0.33 -> 0.54): Diagonal shine sweep on the star
          final shineT = ((t - 0.33) / 0.21).clamp(0.0, 1.0);

          // Phase 3 (0.54 -> 0.78): Ease-out radial reveal of theme background
          final revealT = ((t - 0.54) / 0.24).clamp(0.0, 1.0);
          final revealCurve = Curves.easeOutQuart.transform(revealT);

          // Phase 4 (0.72 -> 1.00): Fade/scale in the official Dekozy logo
          final logoT = ((t - 0.72) / 0.28).clamp(0.0, 1.0);
          final logoCurve = Curves.easeOutCubic.transform(logoT);

          return Stack(
            fit: StackFit.expand,
            children: [
              // Base Klein Blue canvas + expanding theme-aware radial reveal
              CustomPaint(
                painter: _SplashRevealPainter(
                  revealProgress: revealCurve,
                  revealColor: targetBg,
                ),
              ),

              // Dropping & shimmering 4-point star (fades out as full logo fades in)
              if (logoCurve < 1.0)
                Opacity(
                  opacity: (1.0 - logoCurve).clamp(0.0, 1.0),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final h = constraints.maxHeight;
                      final startY = -h * 0.55;
                      final yOffset = startY * (1.0 - dropCurve);

                      return Transform.translate(
                        offset: Offset(0, yOffset),
                        child: Center(
                          child: CustomPaint(
                            size: const Size(84, 84),
                            painter: _StarShinePainter(
                              shineProgress: shineT,
                              starColor: revealCurve > 0.45
                                  ? (dark ? AColors.white : const Color(0xFF18181B))
                                  : AColors.white,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

              // Official Dekozy logo (white-bg / black-bg) fade + subtle scale in
              if (logoCurve > 0.0)
                Center(
                  child: Opacity(
                    opacity: logoCurve,
                    child: Transform.scale(
                      scale: 0.92 + (0.08 * logoCurve),
                      child: Image.asset(
                        logoAsset,
                        width: 240,
                        height: 240,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _SplashRevealPainter extends CustomPainter {
  _SplashRevealPainter({
    required this.revealProgress,
    required this.revealColor,
  });

  final double revealProgress;
  final Color revealColor;

  @override
  void paint(Canvas canvas, Size size) {
    if (revealProgress <= 0) return;
    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius =
        math.sqrt(size.width * size.width + size.height * size.height) * 0.55;
    final paint = Paint()..color = revealColor;
    canvas.drawCircle(center, maxRadius * revealProgress, paint);
  }

  @override
  bool shouldRepaint(covariant _SplashRevealPainter oldDelegate) =>
      oldDelegate.revealProgress != revealProgress ||
      oldDelegate.revealColor != revealColor;
}

class _StarShinePainter extends CustomPainter {
  _StarShinePainter({
    required this.shineProgress,
    required this.starColor,
  });

  final double shineProgress;
  final Color starColor;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final rOuter = size.width * 0.46;
    final rInner = rOuter * 0.24;

    final path = Path()
      ..moveTo(cx, cy - rOuter)
      ..quadraticBezierTo(cx + rInner * 0.4, cy - rInner * 0.4, cx + rOuter, cy)
      ..quadraticBezierTo(cx + rInner * 0.4, cy + rInner * 0.4, cx, cy + rOuter)
      ..quadraticBezierTo(cx - rInner * 0.4, cy + rInner * 0.4, cx - rOuter, cy)
      ..quadraticBezierTo(cx - rInner * 0.4, cy - rInner * 0.4, cx, cy - rOuter)
      ..close();

    canvas.drawPath(path, Paint()..color = starColor);

    // Diagonal shine sweep across the star
    if (shineProgress > 0 && shineProgress < 1) {
      canvas.save();
      canvas.clipPath(path);
      final sweepX = -size.width + (size.width * 2.2 * shineProgress);
      final shinePaint = Paint()
        ..color = Colors.white.withValues(alpha: 0.65)
        ..strokeWidth = 14
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
      canvas.drawLine(
        Offset(sweepX, 0),
        Offset(sweepX + size.width * 0.45, size.height),
        shinePaint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _StarShinePainter oldDelegate) =>
      oldDelegate.shineProgress != shineProgress ||
      oldDelegate.starColor != starColor;
}
