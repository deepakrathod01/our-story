import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../story_scene.dart';

class CharacterStage extends StatelessWidget {
  final CharacterPresence presence;
  final CharacterExpression expression;
  final String? activeSpeaker;

  const CharacterStage({
    super.key,
    required this.presence,
    required this.expression,
    this.activeSpeaker,
  });

  @override
  Widget build(BuildContext context) {
    if (presence == CharacterPresence.none) {
      return const SizedBox.shrink();
    }

    final speakerLower = activeSpeaker?.toLowerCase();
    final herFocused = speakerLower == null ||
        speakerLower == 'her' ||
        speakerLower == 'nikku';
    final himFocused = speakerLower == null ||
        speakerLower == 'him' ||
        speakerLower == 'deepak';

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (presence == CharacterPresence.her ||
            presence == CharacterPresence.both)
          _CharacterPortraitCard(
            key: const ValueKey('char_her'),
            label: 'HER',
            primaryAsset: 'assets/images/characters/her_portrait.jpg',
            fallbackAsset: 'assets/images/characters/protagonist_ref.jpg',
            isFemale: true,
            expression: expression,
            isFocused: herFocused,
            accentColor: AppTheme.rose,
          ),
        if (presence == CharacterPresence.both) const SizedBox(width: 24),
        if (presence == CharacterPresence.him ||
            presence == CharacterPresence.both)
          _CharacterPortraitCard(
            key: const ValueKey('char_him'),
            label: 'HIM',
            primaryAsset: 'assets/images/characters/him_portrait.jpg',
            fallbackAsset: null,
            isFemale: false,
            expression: expression,
            isFocused: himFocused,
            accentColor: AppTheme.champagne,
          ),
      ],
    );
  }
}

class _CharacterPortraitCard extends StatelessWidget {
  final String label;
  final String primaryAsset;
  final String? fallbackAsset;
  final bool isFemale;
  final CharacterExpression expression;
  final bool isFocused;
  final Color accentColor;

  const _CharacterPortraitCard({
    super.key,
    required this.label,
    required this.primaryAsset,
    required this.fallbackAsset,
    required this.isFemale,
    required this.expression,
    required this.isFocused,
    required this.accentColor,
  });

  Widget _buildFallback() {
    if (fallbackAsset != null) {
      return Image.asset(
        fallbackAsset!,
        fit: BoxFit.cover,
        alignment: const Alignment(-0.75, -0.35),
        errorBuilder: (_, _, _) => CustomPaint(
          painter: _AnimeAvatarPainter(
            isFemale: isFemale,
            expression: expression,
            accentColor: accentColor,
          ),
        ),
      );
    }

    return CustomPaint(
      painter: _AnimeAvatarPainter(
        isFemale: isFemale,
        expression: expression,
        accentColor: accentColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 350),
      opacity: isFocused ? 1.0 : 0.45,
      child: AnimatedScale(
        duration: const Duration(milliseconds: 350),
        scale: isFocused ? 1.0 : 0.91,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 118,
              height: 146,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    accentColor.withValues(alpha: 0.24),
                    AppTheme.surface.withValues(alpha: 0.86),
                  ],
                ),
                border: Border.all(
                  color: accentColor.withValues(alpha: isFocused ? 0.72 : 0.22),
                  width: 1.4,
                ),
                boxShadow: isFocused
                    ? [
                        BoxShadow(
                          color: accentColor.withValues(alpha: 0.28),
                          blurRadius: 22,
                          spreadRadius: 1,
                        ),
                      ]
                    : null,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(17),
                child: Image.asset(
                  primaryAsset,
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                  errorBuilder: (_, _, _) => _buildFallback(),
                ),
              ),
            )
                .animate()
                .fadeIn(duration: 500.ms)
                .slideY(begin: 0.08, end: 0, duration: 500.ms)
                .then()
                .animate(
                  onPlay: (controller) => controller.repeat(reverse: true),
                )
                .moveY(
                  begin: 0,
                  end: -4,
                  duration: 2400.ms,
                  curve: Curves.easeInOut,
                )
                .scaleXY(
                  begin: 1.0,
                  end: 1.025,
                  duration: 2400.ms,
                  curve: Curves.easeInOut,
                ),
            const SizedBox(height: 6),
            Text(
              label,
              style: GoogleFonts.manrope(
                fontSize: 9,
                letterSpacing: 2.4,
                fontWeight: FontWeight.w700,
                color: accentColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AnimeAvatarPainter extends CustomPainter {
  final bool isFemale;
  final CharacterExpression expression;
  final Color accentColor;

  _AnimeAvatarPainter({
    required this.isFemale,
    required this.expression,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;

    final auraPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          accentColor.withValues(alpha: 0.28),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(center: Offset(cx, size.height * 0.42), radius: 52),
      );
    canvas.drawCircle(Offset(cx, size.height * 0.42), 52, auraPaint);

    final outfitPaint = Paint()
      ..color = isFemale ? const Color(0xFF9E6476) : const Color(0xFF28304D);
    final shoulderPath = Path()
      ..moveTo(cx - 42, size.height)
      ..quadraticBezierTo(
        cx - 38,
        size.height * 0.72,
        cx - 14,
        size.height * 0.68,
      )
      ..lineTo(cx + 14, size.height * 0.68)
      ..quadraticBezierTo(
        cx + 38,
        size.height * 0.72,
        cx + 42,
        size.height,
      )
      ..close();
    canvas.drawPath(shoulderPath, outfitPaint);

    final skinPaint = Paint()..color = const Color(0xFFF3D5C8);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(cx, size.height * 0.64),
          width: 14,
          height: 18,
        ),
        const Radius.circular(6),
      ),
      skinPaint,
    );

    final hairColor =
        isFemale ? const Color(0xFF33232A) : const Color(0xFF1A1E2E);
    final hairPaint = Paint()..color = hairColor;

    if (isFemale) {
      final backHair = Path()
        ..moveTo(cx - 28, size.height * 0.34)
        ..quadraticBezierTo(
          cx - 34,
          size.height * 0.65,
          cx - 24,
          size.height * 0.78,
        )
        ..lineTo(cx + 24, size.height * 0.78)
        ..quadraticBezierTo(
          cx + 34,
          size.height * 0.65,
          cx + 28,
          size.height * 0.34,
        )
        ..close();
      canvas.drawPath(backHair, hairPaint);
    }

    final faceRect = Rect.fromCenter(
      center: Offset(cx, size.height * 0.42),
      width: isFemale ? 42 : 44,
      height: isFemale ? 48 : 50,
    );
    canvas.drawOval(faceRect, skinPaint);

    final topHair = Path()
      ..addOval(
        Rect.fromCenter(
          center: Offset(cx, size.height * 0.31),
          width: isFemale ? 50 : 48,
          height: isFemale ? 34 : 30,
        ),
      );
    canvas.drawPath(topHair, hairPaint);

    final bangs = Path()
      ..moveTo(cx - 22, size.height * 0.32)
      ..quadraticBezierTo(
        cx - 10,
        size.height * 0.42,
        cx - 2,
        size.height * 0.35,
      )
      ..quadraticBezierTo(
        cx + 8,
        size.height * 0.43,
        cx + 22,
        size.height * 0.32,
      )
      ..lineTo(cx + 22, size.height * 0.24)
      ..lineTo(cx - 22, size.height * 0.24)
      ..close();
    canvas.drawPath(bangs, hairPaint);

    final eyePaint = Paint()..color = const Color(0xFF231820);
    final eyeHighlight = Paint()..color = Colors.white.withValues(alpha: 0.9);
    final eyeRadiusY = expression == CharacterExpression.surprised ? 4.2 : 3.2;

    for (final dx in [-9.0, 9.0]) {
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(cx + dx, size.height * 0.43),
          width: 5.5,
          height: eyeRadiusY * 2,
        ),
        eyePaint,
      );
      canvas.drawCircle(
        Offset(cx + dx - 1.1, size.height * 0.43 - 1.2),
        1.2,
        eyeHighlight,
      );
    }

    if (expression == CharacterExpression.happy ||
        expression == CharacterExpression.surprised) {
      final blushPaint = Paint()
        ..color = AppTheme.rose.withValues(alpha: 0.38);
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(cx - 12, size.height * 0.48),
          width: 7,
          height: 3.5,
        ),
        blushPaint,
      );
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(cx + 12, size.height * 0.48),
          width: 7,
          height: 3.5,
        ),
        blushPaint,
      );
    }

    final mouthPaint = Paint()
      ..color = const Color(0xFF7D4B55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;

    final mouthY = size.height * 0.53;
    switch (expression) {
      case CharacterExpression.happy:
        final smile = Path()
          ..moveTo(cx - 5, mouthY)
          ..quadraticBezierTo(cx, mouthY + 4.5, cx + 5, mouthY);
        canvas.drawPath(smile, mouthPaint);
      case CharacterExpression.surprised:
        canvas.drawCircle(Offset(cx, mouthY + 1), 2.3, mouthPaint);
      case CharacterExpression.thoughtful:
      case CharacterExpression.calm:
        canvas.drawLine(
          Offset(cx - 3.5, mouthY + 1),
          Offset(cx + 3.5, mouthY + 1),
          mouthPaint,
        );
    }
  }

  @override
  bool shouldRepaint(covariant _AnimeAvatarPainter oldDelegate) {
    return oldDelegate.isFemale != isFemale ||
        oldDelegate.expression != expression ||
        oldDelegate.accentColor != accentColor;
  }
}
