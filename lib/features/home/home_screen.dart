import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';
import '../chapters/chapter_selection_screen.dart';
import '../chapters/chapters_repository.dart';
import '../gallery/memories_gallery_screen.dart';
import '../progress/progress_service.dart';
import '../story/story_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _openChapters() {
    Navigator.of(context)
        .push(
          PageRouteBuilder<void>(
            transitionDuration: const Duration(milliseconds: 700),
            pageBuilder: (_, animation, _) => const ChapterSelectionScreen(),
            transitionsBuilder: (_, animation, _, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          ),
        )
        .then((_) {
          if (mounted) setState(() {});
        });
  }

  void _continueStory() {
    final lastChapterId = ProgressService.lastChapterId;
    final lastSceneId = ProgressService.lastSceneId;
    final chapters = ChaptersRepository.chapters;

    final chapter = chapters.firstWhere(
      (c) => c.id == lastChapterId,
      orElse: () => chapters.first,
    );

    final validSceneId =
        lastSceneId != null && chapter.scenes.containsKey(lastSceneId)
            ? lastSceneId
            : chapter.startSceneId;

    Navigator.of(context)
        .push(
          PageRouteBuilder<void>(
            transitionDuration: const Duration(milliseconds: 700),
            pageBuilder: (_, animation, _) => StoryScreen(
              chapter: chapter,
              initialSceneId: validSceneId,
            ),
            transitionsBuilder: (_, animation, _, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          ),
        )
        .then((_) {
          if (mounted) setState(() {});
        });
  }

  void _openMemories() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const MemoriesGalleryScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasProgress = ProgressService.lastChapterId != null;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Opacity(
            opacity: 0.42,
            child: Image.asset(
              'assets/images/backgrounds/ch15_forever_promise.jpg',
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const SizedBox.shrink(),
            ),
          )
              .animate(onPlay: (c) => c.repeat(reverse: true))
              .scale(
                begin: const Offset(1.0, 1.0),
                end: const Offset(1.05, 1.05),
                duration: 14.seconds,
                curve: Curves.easeInOut,
              ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xBB1A162D),
                  Color(0x99101222),
                  Color(0xF5090B16),
                ],
              ),
            ),
          ),
          const CustomPaint(painter: StarFieldPainter()),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                children: [
                  const Spacer(flex: 2),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.champagne.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppTheme.champagne.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Text(
                      '8 MONTHS · 6 DECEMBER',
                      style: GoogleFonts.manrope(
                        fontSize: 9,
                        letterSpacing: 3,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.champagne,
                      ),
                    ),
                  ).animate().fadeIn(delay: 250.ms, duration: 900.ms),
                  const SizedBox(height: 22),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _AvatarBadge(
                        asset: 'assets/images/characters/her_portrait.jpg',
                        name: 'NIKKU',
                        ringColor: AppTheme.rose,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        child: Icon(
                          Icons.favorite_rounded,
                          size: 18,
                          color: AppTheme.rose.withValues(alpha: 0.85),
                        )
                            .animate(
                              onPlay: (c) => c.repeat(reverse: true),
                            )
                            .scaleXY(
                              begin: 0.92,
                              end: 1.12,
                              duration: 1400.ms,
                            ),
                      ),
                      _AvatarBadge(
                        asset: 'assets/images/characters/him_portrait.jpg',
                        name: 'DEEPAK',
                        ringColor: AppTheme.champagne,
                      ),
                    ],
                  ).animate().fadeIn(delay: 400.ms, duration: 1000.ms),
                  const SizedBox(height: 24),
                  Text(
                    'Our Story',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.cormorantGaramond(
                      fontSize: 64,
                      height: 1,
                      color: AppTheme.textPrimary,
                    ),
                  )
                      .animate()
                      .fadeIn(delay: 550.ms, duration: 1200.ms)
                      .slideY(begin: 0.16, end: 0),
                  const SizedBox(height: 14),
                  Text(
                    'Every fight, every laugh, every choice brought us here.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.manrope(
                      fontSize: 12,
                      letterSpacing: 0.8,
                      color: AppTheme.textSecondary,
                    ),
                  ).animate().fadeIn(delay: 850.ms),
                  const Spacer(flex: 3),
                  if (hasProgress) ...[
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        onPressed: _continueStory,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.rose.withValues(alpha: 0.24),
                          foregroundColor: AppTheme.champagne,
                          elevation: 0,
                          side: BorderSide(
                            color: AppTheme.champagne.withValues(alpha: 0.65),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          'CONTINUE OUR STORY',
                          style: GoogleFonts.manrope(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 2.8,
                          ),
                        ),
                      ),
                    ).animate().fadeIn(delay: 1050.ms),
                    const SizedBox(height: 12),
                  ],
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: OutlinedButton(
                      onPressed: _openChapters,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.champagne,
                        side: BorderSide(
                          color: AppTheme.rose.withValues(alpha: 0.7),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            hasProgress ? 'ALL 15 CHAPTERS' : 'START JOURNEY',
                            style: GoogleFonts.manrope(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 3,
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Icon(Icons.arrow_forward_rounded, size: 16),
                        ],
                      ),
                    ),
                  ).animate().fadeIn(delay: 1150.ms).slideY(begin: 0.2, end: 0),
                  const SizedBox(height: 12),
                  TextButton.icon(
                    onPressed: _openMemories,
                    icon: Icon(
                      Icons.auto_awesome_rounded,
                      size: 14,
                      color: AppTheme.champagne.withValues(alpha: 0.85),
                    ),
                    label: Text(
                      'HIDDEN MEMORIES',
                      style: GoogleFonts.manrope(
                        fontSize: 10,
                        letterSpacing: 2.4,
                        color: AppTheme.champagne.withValues(alpha: 0.85),
                      ),
                    ),
                  ).animate().fadeIn(delay: 1300.ms),
                  const SizedBox(height: 18),
                  Text(
                    'MADE WITH LOVE BY DEEPAK FOR NIKKU',
                    style: GoogleFonts.manrope(
                      fontSize: 8,
                      letterSpacing: 2.8,
                      color: AppTheme.textSecondary.withValues(alpha: 0.55),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AvatarBadge extends StatelessWidget {
  final String asset;
  final String name;
  final Color ringColor;

  const _AvatarBadge({
    required this.asset,
    required this.name,
    required this.ringColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: ringColor.withValues(alpha: 0.75),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: ringColor.withValues(alpha: 0.25),
                blurRadius: 16,
              ),
            ],
          ),
          child: ClipOval(
            child: Image.asset(
              asset,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const SizedBox.shrink(),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          name,
          style: GoogleFonts.manrope(
            fontSize: 8.5,
            letterSpacing: 2,
            fontWeight: FontWeight.w600,
            color: ringColor,
          ),
        ),
      ],
    );
  }
}

class StarFieldPainter extends CustomPainter {
  const StarFieldPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFFEAD5B5).withValues(alpha: 0.5);

    for (int i = 0; i < 90; i++) {
      final x = (i * 73.17) % size.width;
      final y = (i * 137.31) % size.height;
      final radius = i % 5 == 0 ? 1.4 : 0.7;
      canvas.drawCircle(Offset(x, y), radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
