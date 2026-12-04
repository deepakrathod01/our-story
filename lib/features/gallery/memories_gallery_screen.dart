import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';
import '../chapters/chapters_repository.dart';
import '../progress/progress_service.dart';
import '../story/story_scene.dart';

class MemoriesGalleryScreen extends StatelessWidget {
  const MemoriesGalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final unlocked = ProgressService.unlockedMemoryIds;
    final entries = <_MemoryEntry>[];

    for (final chapter in ChaptersRepository.chapters) {
      for (final scene in chapter.scenes.values) {
        for (final choice in scene.choices) {
          final memoryId = choice.unlocksMemoryId;
          if (memoryId != null) {
            final target = chapter.scenes[choice.nextSceneId];
            if (target != null) {
              entries.add(
                _MemoryEntry(
                  id: memoryId,
                  chapterNumber: chapter.formattedNumber,
                  scene: target,
                  isUnlocked: unlocked.contains(memoryId),
                ),
              );
            }
          }
        }
      }
    }

    final unlockedCount = entries.where((e) => e.isUnlocked).length;

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 20, 8),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back_rounded),
                  ),
                  const Spacer(),
                  Text(
                    'HIDDEN MEMORIES',
                    style: GoogleFonts.manrope(
                      fontSize: 10,
                      letterSpacing: 3,
                      color: AppTheme.champagne,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '$unlockedCount/${entries.length}',
                    style: GoogleFonts.manrope(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.rose,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
                itemCount: entries.length,
                itemBuilder: (context, index) {
                  final item = entries[index];
                  return _MemoryCard(entry: item)
                      .animate()
                      .fadeIn(
                        delay: Duration(milliseconds: 50 * index),
                        duration: 400.ms,
                      )
                      .slideY(begin: 0.06, end: 0);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MemoryEntry {
  final String id;
  final String chapterNumber;
  final StoryScene scene;
  final bool isUnlocked;

  const _MemoryEntry({
    required this.id,
    required this.chapterNumber,
    required this.scene,
    required this.isUnlocked,
  });
}

class _MemoryCard extends StatelessWidget {
  final _MemoryEntry entry;

  const _MemoryCard({required this.entry});

  @override
  Widget build(BuildContext context) {
    final scene = entry.scene;
    final title = entry.isUnlocked
        ? (scene.memoryTitle ?? scene.title)
        : 'Locked Hidden Memory';
    final preview = entry.isUnlocked && scene.effectiveLines.isNotEmpty
        ? scene.effectiveLines.first.text
        : 'Explore Chapter ${entry.chapterNumber} choices marked with ✨ to unlock this memory.';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: entry.isUnlocked
              ? AppTheme.champagne.withValues(alpha: 0.45)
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
              width: 84,
              height: 98,
              child: entry.isUnlocked && scene.backgroundAsset != null
                  ? Image.asset(
                      scene.backgroundAsset!,
                      fit: BoxFit.cover,
                    )
                  : Container(
                      color: const Color(0xFF101222),
                      child: Icon(
                        entry.isUnlocked
                            ? Icons.auto_awesome_rounded
                            : Icons.lock_outline_rounded,
                        color: entry.isUnlocked
                            ? AppTheme.champagne
                            : AppTheme.textSecondary.withValues(alpha: 0.5),
                      ),
                    ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'CHAPTER ${entry.chapterNumber}',
                    style: GoogleFonts.manrope(
                      fontSize: 8.5,
                      letterSpacing: 2,
                      color: entry.isUnlocked
                          ? AppTheme.champagne
                          : AppTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    title,
                    style: GoogleFonts.cormorantGaramond(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    preview,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.manrope(
                      fontSize: 11,
                      height: 1.45,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
