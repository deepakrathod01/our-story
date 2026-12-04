import '../../features/story/story_choice.dart';
import '../../features/story/story_scene.dart';
import 'chapter_model.dart';

class ChapterFifteen {
  static const String startSceneId = 'losing_old_friends';

  static final ChapterModel chapter = ChapterModel(
    id: 'chapter_15',
    number: 15,
    title: '6 December · Eight Months of Deepak & Nikku',
    subtitle: 'ANNIVERSARY FINALE · 6 DECEMBER',
    monthLabel: '6 DECEMBER',
    startSceneId: startSceneId,
    scenes: scenes,
    isUnlockedByDefault: true,
    coverAsset: 'assets/images/backgrounds/ch15_forever_promise.jpg',
  );

  static const Map<String, StoryScene> scenes = {
    'losing_old_friends': StoryScene(
      id: 'losing_old_friends',
      chapterLabel: 'CHAPTER 15 · JUST THE TWO OF THEM',
      title: 'When the Crowd Thinned Out',
      backgroundAsset: 'assets/images/backgrounds/ch7_healing_together.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.thoughtful,
      atmosphere: AtmosphereType.dust,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'After that, life took an unexpected turn — as if God was quietly clearing space around them.',
        ),
        DialogueLine(
          text:
              'They began losing longtime friends. He lost a friend of 12 years. She lost a friend of 8 years.',
        ),
        DialogueLine(
          text:
              'Suddenly, both of them were alone in the outside world — yet they had the one thing that mattered most: each other.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'secret_alone_together',
          text: 'Remember what having each other meant when friends faded',
          nextSceneId: 'secret_only_each_other',
          isSecret: true,
          unlocksMemoryId: 'ch15_only_each_other',
        ),
        StoryChoice(
          id: 'to_enjoying_love',
          text: 'See how they lived and loved together',
          nextSceneId: 'enjoying_love',
        ),
      ],
    ),

    'secret_only_each_other': StoryScene(
      id: 'secret_only_each_other',
      chapterLabel: 'HIDDEN MEMORY · 12 YEARS & 8 YEARS',
      title: 'Never Truly Alone',
      backgroundAsset: 'assets/images/backgrounds/ch7_healing_together.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.calm,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'When They Had Each Other',
      lines: [
        DialogueLine(
          text:
              'Losing people you knew for 8 or 12 years hurts deeply — yet when the noise faded, they looked across at each other and realized they were still home.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'from_alone_to_love',
          text: 'Continue',
          nextSceneId: 'enjoying_love',
        ),
      ],
    ),

    'enjoying_love': StoryScene(
      id: 'enjoying_love',
      chapterLabel: 'CHAPTER 15 · LIVING & LOVING',
      title: 'Everything Felt Alive',
      backgroundAsset: 'assets/images/backgrounds/ch8_beach_walks.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowPanRight,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'They fought, they lived, they loved deeply, shared every closeness, and had so much fun together.',
        ),
        DialogueLine(
          text:
              'For the first time, they were not just surviving a relationship — they were genuinely enjoying every single day of it.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'to_december_six',
          text: 'Step into 6 December',
          nextSceneId: 'december_six_anniversary',
        ),
      ],
    ),

    'december_six_anniversary': StoryScene(
      id: 'december_six_anniversary',
      chapterLabel: 'CHAPTER 15 · 6 DECEMBER',
      title: 'Eight Months Today',
      backgroundAsset: 'assets/images/backgrounds/ch15_anniversary_toast.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'And now, on 6 December, it is their 8-month anniversary — and somehow, everything still feels brand new.',
        ),
        DialogueLine(
          text:
              'Tonight, they came together to a hotel room to share drinks, laugh, and simply enjoy the quiet, precious time in each other’s arms.',
        ),
        DialogueLine(
          speaker: 'Nikku',
          text: 'Eight months... and it still feels like the very beginning.',
        ),
        DialogueLine(
          speaker: 'Deepak',
          text: 'And we are still just getting started.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'secret_toast',
          text: 'Raise a glass to 8 months together',
          nextSceneId: 'secret_anniversary_toast',
          isSecret: true,
          unlocksMemoryId: 'ch15_anniversary_toast',
        ),
        StoryChoice(
          id: 'to_guided_by_god',
          text: 'Look back at the whole movie of their story',
          nextSceneId: 'guided_by_god',
        ),
      ],
    ),

    'secret_anniversary_toast': StoryScene(
      id: 'secret_anniversary_toast',
      chapterLabel: 'HIDDEN MEMORY · 6 DECEMBER',
      title: 'Cheers to Us',
      backgroundAsset: 'assets/images/backgrounds/ch15_anniversary_toast.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: '8-Month Anniversary Toast',
      lines: [
        DialogueLine(
          text:
              'Here is to a cat video, loud traffic without earphones, a chai tapri confession, Hanuman Mandir prayers, and every laugh in between.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'from_toast_to_god',
          text: 'Continue',
          nextSceneId: 'guided_by_god',
        ),
      ],
    ),

    'guided_by_god': StoryScene(
      id: 'guided_by_god',
      chapterLabel: 'CHAPTER 15 · WRITTEN BY GOD',
      title: 'A Ship That Never Sunk',
      backgroundAsset: 'assets/images/backgrounds/ch15_forever_promise.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.slowPanLeft,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'From the day they first started talking until tonight, their whole journey felt like a movie — cute, loving, messy, real.',
        ),
        DialogueLine(
          text:
              'Through every storm, their Titanic never sunk — because it was guided by God, not anybody else.',
        ),
        DialogueLine(
          text:
              'Their story is written now, and nobody can ever separate them.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'to_forever',
          text: 'Read their promise for the future',
          nextSceneId: 'deepak_and_nikku_forever',
        ),
      ],
    ),

    'deepak_and_nikku_forever': StoryScene(
      id: 'deepak_and_nikku_forever',
      chapterLabel: 'OUR STORY · 8-MONTH ANNIVERSARY FINALE',
      title: 'Deepak & Nikku',
      backgroundAsset: 'assets/images/backgrounds/ch15_forever_promise.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'They will love each other more and more every single day. The road to marriage will not be easy — it is going to take strength, patience, and everything they have.',
        ),
        DialogueLine(
          text:
              'Yet at the end of that road, they will marry each other — and stay together for life.',
        ),
        DialogueLine(
          text:
              'Happy 8-Month Anniversary, Nikku. Forever yours — Deepak & Nikku, the cutest couple there ever were.',
        ),
      ],
    ),
  };
}
