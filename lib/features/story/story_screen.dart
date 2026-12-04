import 'dart:async';

import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:our_story/features/chapters/chapter_model.dart';
import 'package:our_story/features/chapters/chapter_one.dart';
import 'package:our_story/features/chapters/chapters_repository.dart';

import '../../core/theme/app_theme.dart';
import '../gallery/memories_gallery_screen.dart';
import '../progress/progress_service.dart';
import 'story_choice.dart';
import 'story_engine.dart';
import 'story_scene.dart';
import 'widgets/atmosphere_layer.dart';
import 'widgets/character_stage.dart';

class StoryScreen extends StatefulWidget {
  final ChapterModel? chapter;
  final String? initialSceneId;

  const StoryScreen({super.key, this.chapter, this.initialSceneId});

  @override
  State<StoryScreen> createState() => _StoryScreenState();
}

class _StoryScreenState extends State<StoryScreen> {
  late final ChapterModel _chapter;
  late final StoryEngine engine;
  int _lineIndex = 0;
  int _visibleCharCount = 0;
  Timer? _typewriterTimer;

  @override
  void initState() {
    super.initState();
    _chapter = widget.chapter ?? ChapterOne.chapter;
    final startId = widget.initialSceneId != null &&
            _chapter.scenes.containsKey(widget.initialSceneId)
        ? widget.initialSceneId!
        : _chapter.startSceneId;

    engine = StoryEngine(
      scenes: _chapter.scenes,
      startSceneId: startId,
    );
    _recordCurrentScene();
    _startLineTypewriter();
  }

  @override
  void dispose() {
    _typewriterTimer?.cancel();
    super.dispose();
  }

  void _recordCurrentScene() {
    ProgressService.saveProgress(
      chapterId: _chapter.id,
      sceneId: engine.currentScene.id,
    );
    if (engine.currentScene.isEnding) {
      ProgressService.markChapterCompleted(_chapter.id);
    }
  }

  List<DialogueLine> get _currentLines => engine.currentScene.effectiveLines;

  DialogueLine? get _currentLine {
    if (_currentLines.isEmpty) return null;
    final clamped = _lineIndex.clamp(0, _currentLines.length - 1);
    return _currentLines[clamped];
  }

  bool get _isLineComplete {
    final line = _currentLine;
    if (line == null) return true;
    return _visibleCharCount >= line.text.length;
  }

  bool get _isLastLine => _lineIndex >= _currentLines.length - 1;

  void _startLineTypewriter() {
    _typewriterTimer?.cancel();
    final line = _currentLine;
    if (line == null) return;

    _visibleCharCount = 0;
    _typewriterTimer = Timer.periodic(
      const Duration(milliseconds: 22),
      (timer) {
        if (!mounted) {
          timer.cancel();
          return;
        }
        if (_visibleCharCount >= line.text.length) {
          timer.cancel();
          return;
        }
        setState(() {
          _visibleCharCount++;
        });
      },
    );
  }

  void _onDialogueTap() {
    final line = _currentLine;
    if (line == null) return;

    if (!_isLineComplete) {
      _typewriterTimer?.cancel();
      setState(() {
        _visibleCharCount = line.text.length;
      });
      return;
    }

    if (!_isLastLine) {
      setState(() {
        _lineIndex++;
      });
      _startLineTypewriter();
    }
  }

  void _selectChoice(StoryChoice choice) {
    if (choice.unlocksMemoryId != null) {
      ProgressService.unlockMemory(choice.unlocksMemoryId!);
    }

    setState(() {
      engine.choose(choice);
      _lineIndex = 0;
    });
    _recordCurrentScene();
    _startLineTypewriter();
  }

  void _restartChapter() {
    setState(() {
      engine.restart(_chapter.startSceneId);
      _lineIndex = 0;
    });
    _recordCurrentScene();
    _startLineTypewriter();
  }

  ChapterModel? get _nextChapter {
    final chapters = ChaptersRepository.chapters;
    final currentIdx = chapters.indexWhere((c) => c.id == _chapter.id);
    if (currentIdx == -1 || currentIdx + 1 >= chapters.length) return null;
    return chapters[currentIdx + 1];
  }

  void _openNextChapter() {
    final next = _nextChapter;
    if (next == null) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 650),
        pageBuilder: (_, animation, _) => StoryScreen(chapter: next),
        transitionsBuilder: (_, animation, _, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  Future<bool> _handleBack() async {
    if (engine.history.length > 1) {
      setState(() {
        engine.history.removeLast();
        final previousId = engine.history.last;
        engine.currentScene = _chapter.scenes[previousId]!;
        _lineIndex = 0;
      });
      _recordCurrentScene();
      _startLineTypewriter();
      return false;
    }
    return true;
  }

  List<Color> _backdropColorsFor(StoryScene scene) {
    switch (scene.atmosphere) {
      case AtmosphereType.rain:
        return const [
          Color(0xFF1A1E33),
          Color(0xFF0E1222),
          Color(0xFF070912),
        ];
      case AtmosphereType.warmGlow:
        return const [
          Color(0xFF2D2036),
          Color(0xFF191326),
          Color(0xFF0B0B16),
        ];
      case AtmosphereType.stars:
        return const [
          Color(0xFF201C3A),
          Color(0xFF111226),
          Color(0xFF070812),
        ];
      case AtmosphereType.dust:
      case AtmosphereType.none:
        return const [
          Color(0xFF252039),
          Color(0xFF111322),
          Color(0xFF090B16),
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final StoryScene scene = engine.currentScene;
    final DialogueLine? line = _currentLine;
    final bool showActions = _isLastLine && _isLineComplete;

    return PopScope(
      canPop: engine.history.length <= 1,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && mounted) {
          _handleBack();
        }
      },
      child: Scaffold(
        backgroundColor: AppTheme.background,
        body: Stack(
          fit: StackFit.expand,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 900),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: _backdropColorsFor(scene),
                ),
              ),
            ),

            if (scene.backgroundAsset != null)
              Opacity(
                    opacity: 0.76,
                    child: Image.asset(
                      scene.backgroundAsset!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => const SizedBox.shrink(),
                    ),
                  )
                  .animate(key: ValueKey('bg_${scene.id}'))
                  .fadeIn(duration: 700.ms)
                  .scale(
                    begin: const Offset(1.0, 1.0),
                    end: const Offset(1.06, 1.06),
                    duration: 12.seconds,
                    curve: Curves.easeInOut,
                  ),

            AtmosphereLayer(type: scene.atmosphere),

            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.0, 0.42, 1.0],
                  colors: [
                    Color(0x80090B16),
                    Colors.transparent,
                    Color(0xF0090B16),
                  ],
                ),
              ),
            ),

            SafeArea(
              child: Column(
                children: [
                  _buildTopBar(scene),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 500),
                      child: Padding(
                        key: ValueKey(scene.id),
                        padding: const EdgeInsets.fromLTRB(24, 14, 24, 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (scene.isSecretScene)
                              Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: AppTheme.champagne.withValues(
                                    alpha: 0.14,
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: AppTheme.champagne.withValues(
                                      alpha: 0.45,
                                    ),
                                  ),
                                ),
                                child: Text(
                                  'HIDDEN MEMORY UNLOCKED',
                                  style: GoogleFonts.manrope(
                                    fontSize: 9,
                                    letterSpacing: 2,
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.champagne,
                                  ),
                                ),
                              ).animate().fadeIn().slideY(begin: -0.2, end: 0),

                            Text(
                              scene.chapterLabel,
                              style: GoogleFonts.manrope(
                                fontSize: 9,
                                letterSpacing: 2.5,
                                color: AppTheme.champagne,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              scene.title,
                              style: GoogleFonts.cormorantGaramond(
                                fontSize: 36,
                                height: 1.05,
                                fontWeight: FontWeight.w500,
                                color: AppTheme.textPrimary,
                              ),
                            ).animate().fadeIn(duration: 600.ms),

                            if (scene.transition ==
                                SceneTransitionType.phoneNotification)
                              _buildNotificationBanner(),

                            const Spacer(),

                            if (scene.presence != CharacterPresence.none) ...[
                              CharacterStage(
                                presence: scene.presence,
                                expression: scene.expression,
                                activeSpeaker: line?.speaker,
                              ),
                              const SizedBox(height: 16),
                            ],

                            if (showActions) ...[
                              if (scene.choices.isNotEmpty) ...[
                                Text(
                                  'CHOOSE NEXT',
                                  style: GoogleFonts.manrope(
                                    fontSize: 9,
                                    letterSpacing: 3,
                                    color: AppTheme.champagne,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                ...scene.choices.asMap().entries.map((entry) {
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 10),
                                    child: _buildChoice(entry.value, entry.key),
                                  );
                                }),
                                const SizedBox(height: 10),
                              ] else ...[
                                _buildEnding(),
                                const SizedBox(height: 12),
                              ],
                            ],

                            if (line != null) _buildDialogueBox(line),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationBanner() {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: BoxDecoration(
        color: AppTheme.surface.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppTheme.champagne.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          Icon(
            Icons.notifications_active_outlined,
            size: 18,
            color: AppTheme.champagne,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'New message notification',
              style: GoogleFonts.manrope(
                fontSize: 12,
                color: AppTheme.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 250.ms).slideY(begin: -0.25, end: 0);
  }

  Widget _buildDialogueBox(DialogueLine line) {
    final visibleText = line.text.substring(
      0,
      _visibleCharCount.clamp(0, line.text.length),
    );

    return GestureDetector(
      onTap: _onDialogueTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
        decoration: BoxDecoration(
          color: AppTheme.surface.withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppTheme.rose.withValues(alpha: 0.35),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.4),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!line.isNarration) ...[
              Text(
                line.speaker!.toUpperCase(),
                style: GoogleFonts.manrope(
                  fontSize: 10,
                  letterSpacing: 2.2,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.champagne,
                ),
              ),
              const SizedBox(height: 8),
            ],
            Text(
              visibleText,
              style: GoogleFonts.manrope(
                fontSize: 13.5,
                height: 1.75,
                fontStyle: line.isThought ? FontStyle.italic : FontStyle.normal,
                color: line.isThought
                    ? AppTheme.champagne.withValues(alpha: 0.92)
                    : AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${_lineIndex + 1} / ${_currentLines.length}',
                  style: GoogleFonts.manrope(
                    fontSize: 10,
                    color: AppTheme.textSecondary.withValues(alpha: 0.7),
                  ),
                ),
                if (!_isLastLine || !_isLineComplete)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _isLineComplete ? 'TAP TO CONTINUE' : 'TAP',
                        style: GoogleFonts.manrope(
                          fontSize: 9,
                          letterSpacing: 1.8,
                          color: AppTheme.rose,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: 16,
                        color: AppTheme.rose,
                      ),
                    ],
                  )
                      .animate(
                        onPlay: (controller) => controller.repeat(reverse: true),
                      )
                      .fadeIn(duration: 600.ms),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(StoryScene scene) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 8, 22, 8),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () {
                  if (engine.history.length > 1) {
                    _handleBack();
                  } else {
                    Navigator.pop(context);
                  }
                },
                icon: const Icon(
                  Icons.arrow_back_rounded,
                  color: AppTheme.textPrimary,
                ),
              ),
              const Spacer(),
              Text(
                'CHAPTER ${_chapter.formattedNumber}',
                style: GoogleFonts.manrope(
                  fontSize: 10,
                  letterSpacing: 3,
                  color: AppTheme.champagne,
                ),
              ),
              const Spacer(),
              const SizedBox(width: 48),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: (engine.history.length / 8).clamp(0.08, 1.0),
              minHeight: 2,
              backgroundColor: Colors.white.withValues(alpha: 0.08),
              valueColor: const AlwaysStoppedAnimation(AppTheme.rose),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChoice(StoryChoice choice, int index) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () => _selectChoice(choice),
        style: OutlinedButton.styleFrom(
          backgroundColor: AppTheme.surface.withValues(alpha: 0.78),
          foregroundColor: AppTheme.textPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          side: BorderSide(
            color: choice.isSecret
                ? AppTheme.champagne.withValues(alpha: 0.6)
                : AppTheme.rose.withValues(alpha: 0.4),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.centerLeft,
        ),
        child: Row(
          children: [
            Text(
              '0${index + 1}',
              style: GoogleFonts.cormorantGaramond(
                fontSize: 20,
                color: AppTheme.champagne,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                choice.text,
                style: GoogleFonts.manrope(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Icon(
              choice.isSecret
                  ? Icons.auto_awesome_rounded
                  : Icons.arrow_forward_ios_rounded,
              size: 13,
              color: AppTheme.champagne,
            ),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(
          delay: Duration(milliseconds: 140 * index),
          duration: 420.ms,
        )
        .slideY(begin: 0.12, end: 0);
  }

  Widget _buildEnding() {
    final next = _nextChapter;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (next != null) ...[
          ElevatedButton(
            onPressed: _openNextChapter,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.rose.withValues(alpha: 0.24),
              foregroundColor: AppTheme.champagne,
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 16),
              side: BorderSide(color: AppTheme.champagne.withValues(alpha: 0.6)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'NEXT · CHAPTER ${next.formattedNumber}',
              style: GoogleFonts.manrope(
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                letterSpacing: 2.2,
              ),
            ),
          ),
          const SizedBox(height: 10),
        ] else ...[
          ElevatedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const MemoriesGalleryScreen(),
                ),
              );
            },
            icon: const Icon(Icons.auto_awesome_rounded, size: 15),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.champagne.withValues(alpha: 0.16),
              foregroundColor: AppTheme.champagne,
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 16),
              side: BorderSide(color: AppTheme.champagne.withValues(alpha: 0.6)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            label: Text(
              'VIEW HIDDEN MEMORIES',
              style: GoogleFonts.manrope(
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                letterSpacing: 2.2,
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
        OutlinedButton(
          onPressed: _restartChapter,
          style: OutlinedButton.styleFrom(
            backgroundColor: AppTheme.surface.withValues(alpha: 0.8),
            foregroundColor: AppTheme.champagne,
            padding: const EdgeInsets.symmetric(vertical: 15),
            side: BorderSide(color: AppTheme.rose.withValues(alpha: 0.55)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(
            'REPLAY CHAPTER ${_chapter.formattedNumber}',
            style: GoogleFonts.manrope(fontSize: 10, letterSpacing: 2),
          ),
        ),
        const SizedBox(height: 6),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            'RETURN TO CHAPTERS',
            style: GoogleFonts.manrope(
              fontSize: 9,
              letterSpacing: 2,
              color: AppTheme.textSecondary,
            ),
          ),
        ),
      ],
    );
  }
}
