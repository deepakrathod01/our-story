import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../story_scene.dart';

class AtmosphereLayer extends StatefulWidget {
  final AtmosphereType type;

  const AtmosphereLayer({super.key, required this.type});

  @override
  State<AtmosphereLayer> createState() => _AtmosphereLayerState();
}

class _AtmosphereLayerState extends State<AtmosphereLayer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.type == AtmosphereType.none) {
      return const SizedBox.shrink();
    }

    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return CustomPaint(
            painter: _AtmospherePainter(
              type: widget.type,
              progress: _controller.value,
            ),
            size: Size.infinite,
          );
        },
      ),
    );
  }
}

class _AtmospherePainter extends CustomPainter {
  final AtmosphereType type;
  final double progress;

  _AtmospherePainter({required this.type, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    switch (type) {
      case AtmosphereType.rain:
        _paintRain(canvas, size);
      case AtmosphereType.stars:
        _paintStars(canvas, size);
      case AtmosphereType.dust:
        _paintDust(canvas, size);
      case AtmosphereType.warmGlow:
        _paintWarmGlow(canvas, size);
      case AtmosphereType.none:
        break;
    }
  }

  void _paintRain(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFB8C6E8).withValues(alpha: 0.22)
      ..strokeWidth = 1.1
      ..strokeCap = StrokeCap.round;

    const dropCount = 55;
    for (int i = 0; i < dropCount; i++) {
      final seed = i * 37.7;
      final speed = 1.0 + (i % 3) * 0.35;
      final x = (seed * 19.3) % size.width;
      final y = ((seed * 41.1) + progress * size.height * speed * 2.5) %
          size.height;
      final length = 14.0 + (i % 4) * 6.0;
      canvas.drawLine(
        Offset(x, y),
        Offset(x - 3.5, y + length),
        paint,
      );
    }
  }

  void _paintStars(Canvas canvas, Size size) {
    for (int i = 0; i < 65; i++) {
      final x = (i * 83.17) % size.width;
      final y = (i * 127.31) % (size.height * 0.72);
      final twinkle =
          0.25 + 0.55 * (0.5 + 0.5 * math.sin(progress * math.pi * 2 + i));
      final paint = Paint()
        ..color = AppTheme.champagne.withValues(alpha: twinkle);
      final radius = i % 6 == 0 ? 1.6 : 0.85;
      canvas.drawCircle(Offset(x, y), radius, paint);
    }
  }

  void _paintDust(Canvas canvas, Size size) {
    for (int i = 0; i < 32; i++) {
      final baseX = (i * 67.3) % size.width;
      final baseY = (i * 113.7) % size.height;
      final driftX = math.sin(progress * math.pi * 2 + i) * 18;
      final driftY = -((progress * 60 + i * 15) % 80);
      final x = (baseX + driftX) % size.width;
      final y = (baseY + driftY + size.height) % size.height;
      final alpha =
          0.12 + 0.22 * (0.5 + 0.5 * math.cos(progress * math.pi * 2 + i));
      final paint = Paint()
        ..color = AppTheme.champagne.withValues(alpha: alpha);
      canvas.drawCircle(Offset(x, y), 1.4 + (i % 3) * 0.6, paint);
    }
  }

  void _paintWarmGlow(Canvas canvas, Size size) {
    final pulse = 0.5 + 0.5 * math.sin(progress * math.pi * 2);
    final center = Offset(size.width * 0.5, size.height * 0.32);
    final radius = size.width * (0.55 + pulse * 0.08);

    final shader = RadialGradient(
      colors: [
        AppTheme.rose.withValues(alpha: 0.14 + pulse * 0.05),
        AppTheme.champagne.withValues(alpha: 0.06),
        Colors.transparent,
      ],
    ).createShader(Rect.fromCircle(center: center, radius: radius));

    canvas.drawCircle(center, radius, Paint()..shader = shader);
    _paintDust(canvas, size);
  }

  @override
  bool shouldRepaint(covariant _AtmospherePainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.type != type;
  }
}
