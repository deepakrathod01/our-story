import 'story_choice.dart';

enum AtmosphereType {
  none,
  rain,
  dust,
  stars,
  warmGlow,
}

enum CameraMotion {
  none,
  slowZoomIn,
  slowPanLeft,
  slowPanRight,
  gentleFloat,
}

enum SceneTransitionType {
  fade,
  flashback,
  shake,
  phoneNotification,
}

enum CharacterPresence {
  none,
  her,
  him,
  both,
}

enum CharacterExpression {
  calm,
  happy,
  surprised,
  thoughtful,
}

class DialogueLine {
  final String? speaker;
  final String text;
  final bool isThought;
  final String? expressionAsset;
  final String? voiceAsset;
  final String? sfxAsset;

  const DialogueLine({
    this.speaker,
    required this.text,
    this.isThought = false,
    this.expressionAsset,
    this.voiceAsset,
    this.sfxAsset,
  });

  bool get isNarration => speaker == null || speaker!.isEmpty;
}

class StoryScene {
  final String id;
  final String chapterLabel;
  final String title;
  final String? narration;
  final List<DialogueLine> lines;
  final String? backgroundAsset;
  final String? characterAsset;
  final String? foregroundAsset;
  final CharacterPresence presence;
  final CharacterExpression expression;
  final AtmosphereType atmosphere;
  final CameraMotion cameraMotion;
  final SceneTransitionType transition;
  final String? musicTrack;
  final String? ambienceTrack;
  final bool isSecretScene;
  final String? memoryTitle;
  final List<StoryChoice> choices;

  const StoryScene({
    required this.id,
    required this.chapterLabel,
    required this.title,
    this.narration,
    this.lines = const [],
    this.backgroundAsset,
    this.characterAsset,
    this.foregroundAsset,
    this.presence = CharacterPresence.none,
    this.expression = CharacterExpression.calm,
    this.atmosphere = AtmosphereType.none,
    this.cameraMotion = CameraMotion.slowZoomIn,
    this.transition = SceneTransitionType.fade,
    this.musicTrack,
    this.ambienceTrack,
    this.isSecretScene = false,
    this.memoryTitle,
    this.choices = const [],
  });

  bool get isEnding => choices.isEmpty;

  /// Returns structured [DialogueLine]s, falling back to splitting [narration]
  /// by paragraph if [lines] is not explicitly provided.
  List<DialogueLine> get effectiveLines {
    if (lines.isNotEmpty) return lines;
    if (narration == null || narration!.trim().isEmpty) return const [];

    return narration!
        .split('\n\n')
        .map((paragraph) => paragraph.trim())
        .where((paragraph) => paragraph.isNotEmpty)
        .map((paragraph) => DialogueLine(text: paragraph))
        .toList();
  }
}
