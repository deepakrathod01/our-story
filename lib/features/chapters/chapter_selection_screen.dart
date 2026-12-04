import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';
import '../gallery/memories_gallery_screen.dart';
import '../progress/progress_service.dart';
import '../story/story_screen.dart';
import 'chapter_model.dart';
import 'chapters_repository.dart';

class ChapterSelectionScreen extends StatefulWidget {
  const ChapterSelectionScreen({super.key});

  @override
  State<ChapterSelectionScreen> createState() => _ChapterSelectionScreenState();
}

class _ChapterSelectionScreenState extends State<ChapterSelectionScreen> {
  void _openChapter(ChapterModel chapter) {
    Navigator.of(context)
        .push(
          MaterialPageRoute<void>(
            builder: (_) => StoryScreen(chapter: chapter),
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
    final chapters = ChaptersRepository.chapters;
    final completedIds = ProgressService.completedChapterIds;

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back_rounded),
                  ),
                  const Spacer(),
                  Text(
                    'OUR JOURNEY',
                    style: GoogleFonts.manrope(
                      fontSize: 10,
                      letterSpacing: 3,
                      color: AppTheme.champagne,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: _openMemories,
                    tooltip: 'Hidden Memories',
                    icon: const Icon(
                      Icons.auto_awesome_rounded,
                      size: 20,
                      color: AppTheme.champagne,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
                children: [
                  Text(
                    'Fifteen chapters.',
                    style: GoogleFonts.cormorantGaramond(
                      fontSize: 44,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Deepak & Nikku — every memory that brought us to 6 December.',
                    style: GoogleFonts.manrope(
                      fontSize: 12,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 28),
                  ...chapters.map((chapter) {
                    final unlocked = chapter.isUnlockedByDefault;
                    final completed = completedIds.contains(chapter.id);

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Material(
                        color: AppTheme.surface,
                        borderRadius: BorderRadius.circular(12),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: unlocked ? () => _openChapter(chapter) : null,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: completed
                                    ? AppTheme.champagne.withValues(alpha: 0.55)
                                    : unlocked
                                        ? AppTheme.rose.withValues(alpha: 0.45)
                                        : Colors.white.withValues(alpha: 0.07),
                              ),
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: const BorderRadius.horizontal(
                                    left: Radius.circular(11),
                                  ),
                                  child: SizedBox(
                                    width: 72,
                                    height: 88,
                                    child: chapter.coverAsset != null
                                        ? Image.asset(
                                            chapter.coverAsset!,
                                            fit: BoxFit.cover,
                                            errorBuilder: (_, _, _) =>
                                                const SizedBox.shrink(),
                                          )
                                        : Container(
                                            color: const Color(0xFF101222),
                                          ),
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              'CH ${chapter.formattedNumber}',
                                              style: GoogleFonts.manrope(
                                                fontSize: 9,
                                                letterSpacing: 2,
                                                fontWeight: FontWeight.w700,
                                                color: AppTheme.champagne,
                                              ),
                                            ),
                                            if (completed) ...[
                                              const SizedBox(width: 8),
                                              Icon(
                                                Icons.check_circle_rounded,
                                                size: 13,
                                                color: AppTheme.champagne,
                                              ),
                                            ],
                                          ],
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          chapter.title,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.manrope(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: AppTheme.textPrimary,
                                          ),
                                        ),
                                        const SizedBox(height: 5),
                                        Text(
                                          chapter.subtitle,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.manrope(
                                            fontSize: 8.5,
                                            letterSpacing: 1.2,
                                            color: AppTheme.textSecondary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 14),
                                  child: Icon(
                                    unlocked
                                        ? Icons.arrow_forward_ios_rounded
                                        : Icons.lock_outline_rounded,
                                    size: 14,
                                    color: unlocked
                                        ? AppTheme.champagne
                                        : AppTheme.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    )
                        .animate()
                        .fadeIn(
                          delay: Duration(milliseconds: 45 * chapter.number),
                          duration: 380.ms,
                        )
                        .slideY(begin: 0.06, end: 0);
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
