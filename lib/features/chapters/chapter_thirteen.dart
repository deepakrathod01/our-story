import '../../features/story/story_choice.dart';
import '../../features/story/story_scene.dart';
import 'chapter_model.dart';

class ChapterThirteen {
  static const String startSceneId = 'morning_messages';

  static final ChapterModel chapter = ChapterModel(
    id: 'chapter_13',
    number: 13,
    title: 'Hanuman Mandir & The Tearful Hug',
    subtitle: 'THE HARDEST STORM · PART II',
    monthLabel: 'THE FOURTH DAY',
    startSceneId: startSceneId,
    scenes: scenes,
    isUnlockedByDefault: true,
    coverAsset: 'assets/images/backgrounds/ch13_mandir_hug.jpg',
  );

  static const Map<String, StoryScene> scenes = {
    'morning_messages': StoryScene(
      id: 'morning_messages',
      chapterLabel: 'CHAPTER 13 · THE FOURTH MORNING',
      title: 'Hurtful Words',
      backgroundAsset: 'assets/images/backgrounds/ch2_december_silence.jpg',
      presence: CharacterPresence.her,
      expression: CharacterExpression.thoughtful,
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'On the third night, she had fallen asleep before his overthinking could ever be cleared.',
        ),
        DialogueLine(
          text:
              'Still angry, he had sent a flood of harsh, hurtful words — and while he slept, she woke up and read every single one of them.',
        ),
        DialogueLine(
          text:
              'What he said was so wrong that she broke down crying. Yet even then, she did not walk away — she still tried to hold onto him.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'to_the_call',
          text: 'Hear what happened when they got on a call',
          nextSceneId: 'i_hate_you_call',
        ),
      ],
    ),

    'i_hate_you_call': StoryScene(
      id: 'i_hate_you_call',
      chapterLabel: 'CHAPTER 13 · THE BREAKING POINT',
      title: 'Phone Turned Off',
      backgroundAsset: 'assets/images/backgrounds/ch12_silent_heartbreak.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.surprised,
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.slowPanLeft,
      transition: SceneTransitionType.shake,
      lines: [
        DialogueLine(
          text:
              'Blinded by ego, he kept saying cruel things — until on a call, he said he hated her a lot.',
        ),
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text:
              'I know my mistake was never intentional... so why is he hurting me like this? This is enough.',
        ),
        DialogueLine(
          text:
              'Crying, she cut the call, turned off her phone, and walked out of her home to somewhere nobody knew.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'see_him_at_office',
          text: 'See his panic when he could not reach her',
          nextSceneId: 'running_from_office',
        ),
      ],
    ),

    'running_from_office': StoryScene(
      id: 'running_from_office',
      chapterLabel: 'CHAPTER 13 · THE SEARCH',
      title: 'Running From Office',
      backgroundAsset: 'assets/images/backgrounds/ch9_running_to_find_her.jpg',
      presence: CharacterPresence.him,
      expression: CharacterExpression.surprised,
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.shake,
      lines: [
        DialogueLine(
          text:
              'He was at his new job when terror hit him. In the evening, he ran straight out of the office.',
        ),
        DialogueLine(
          text:
              'He called her over and over. Switched off. He sent his sister to check her house. He called her friend — only to hear that she had told nobody where she was going.',
        ),
        DialogueLine(
          speaker: 'Him',
          isThought: true,
          text: 'Please pick up... please be safe. Where are you?',
        ),
        DialogueLine(
          text:
              'And then, finally, her phone rang through — and she picked up.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'find_her_at_mandir',
          text: 'Find out where she was',
          nextSceneId: 'hanuman_mandir_prayer',
        ),
      ],
    ),

    'hanuman_mandir_prayer': StoryScene(
      id: 'hanuman_mandir_prayer',
      chapterLabel: 'CHAPTER 13 · HANUMAN MANDIR',
      title: 'A Prayer For Peace',
      backgroundAsset: 'assets/images/backgrounds/ch13_mandir_prayer.jpg',
      presence: CharacterPresence.her,
      expression: CharacterExpression.calm,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'She was sitting quietly inside Hanuman Mandir.',
        ),
        DialogueLine(
          text:
              'Not running away to disappear — she had gone to God, manifesting and praying with all her heart: "Please end this fight between us."',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'secret_prayer',
          text: 'Listen to her quiet prayer in the temple',
          nextSceneId: 'secret_her_prayer',
          isSecret: true,
          unlocksMemoryId: 'ch13_her_prayer',
        ),
        StoryChoice(
          id: 'he_arrives_at_mandir',
          text: 'See the moment he arrived and saw her',
          nextSceneId: 'the_tight_hug',
        ),
      ],
    ),

    'secret_her_prayer': StoryScene(
      id: 'secret_her_prayer',
      chapterLabel: 'HIDDEN MEMORY · HANUMAN MANDIR',
      title: 'End This Fight',
      backgroundAsset: 'assets/images/backgrounds/ch13_mandir_prayer.jpg',
      presence: CharacterPresence.her,
      expression: CharacterExpression.calm,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'Her Prayer at Hanuman Mandir',
      lines: [
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text:
              'Even after everything he said in anger, all I want is for this pain between us to stop. Please fix us.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'from_prayer_to_hug',
          text: 'Watch him run into the temple',
          nextSceneId: 'the_tight_hug',
        ),
      ],
    ),

    'the_tight_hug': StoryScene(
      id: 'the_tight_hug',
      chapterLabel: 'CHAPTER 13 · RELIEF',
      title: 'Held Tight, Crying',
      backgroundAsset: 'assets/images/backgrounds/ch13_mandir_hug.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.thoughtful,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'Scared, breathless, and naive, he finally reached Hanuman Mandir and saw her sitting there.',
        ),
        DialogueLine(
          text:
              'He ran straight to her and hugged her tightly — crying and sobbing in her arms, overwhelmed by the sheer terror that she might have done something to hurt herself.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'secret_embrace',
          text: 'Hold onto that tearful embrace',
          nextSceneId: 'secret_temple_embrace',
          isSecret: true,
          unlocksMemoryId: 'ch13_temple_embrace',
        ),
        StoryChoice(
          id: 'finish_ch13',
          text: 'Close Chapter Thirteen',
          nextSceneId: 'chapter_thirteen_end',
        ),
      ],
    ),

    'secret_temple_embrace': StoryScene(
      id: 'secret_temple_embrace',
      chapterLabel: 'HIDDEN MEMORY · NEVER AGAIN',
      title: 'The Ego Melted',
      backgroundAsset: 'assets/images/backgrounds/ch13_mandir_hug.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.calm,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'Sobbing in Relief at the Mandir',
      lines: [
        DialogueLine(
          text:
              'Every ounce of ego vanished the second his arms wrapped around her. All that remained was gratitude that she was safe, and the quiet promise never to let anger speak louder than love again.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'to_ch13_end',
          text: 'Continue',
          nextSceneId: 'chapter_thirteen_end',
        ),
      ],
    ),

    'chapter_thirteen_end': StoryScene(
      id: 'chapter_thirteen_end',
      chapterLabel: 'CHAPTER 13 · COMPLETE',
      title: 'Prayer Answered',
      backgroundAsset: 'assets/images/backgrounds/ch13_mandir_hug.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.calm,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'The darkest morning. A switched-off phone. A frantic search across the city. And a quiet prayer inside Hanuman Mandir.',
        ),
        DialogueLine(
          text:
              'When he held her and sobbed in relief, the storm finally broke — and they found their way back to each other.',
        ),
      ],
    ),
  };
}
