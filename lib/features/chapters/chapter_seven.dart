import '../../features/story/story_choice.dart';
import '../../features/story/story_scene.dart';
import 'chapter_model.dart';

class ChapterSeven {
  static const String startSceneId = 'pain_and_confusion';

  static final ChapterModel chapter = ChapterModel(
    id: 'chapter_7',
    number: 7,
    title: 'Sorries, Thank Yous & 25 and 21',
    subtitle: 'HEALING TOGETHER · APRIL',
    monthLabel: 'APRIL',
    startSceneId: startSceneId,
    scenes: scenes,
    isUnlockedByDefault: true,
    coverAsset: 'assets/images/backgrounds/ch7_tapri_couple.jpg',
  );

  static const Map<String, StoryScene> scenes = {
    'pain_and_confusion': StoryScene(
      id: 'pain_and_confusion',
      chapterLabel: 'CHAPTER 07 · GROWING PAINS',
      title: 'Learning How to Love',
      backgroundAsset: 'assets/images/backgrounds/ch7_healing_together.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.thoughtful,
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'Loving each other did not erase the past overnight. This chapter held a lot of pain too.',
        ),
        DialogueLine(
          text:
              'They were both confused at times — unsure of what to do and what not to do, still learning how to hold someone gently without hurting.',
        ),
        DialogueLine(
          text:
              'There were a lot of sorries. A lot of thank yous. And underneath all of it, a lot of love between them.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'secret_sorries',
          text: 'Look closer at all those sorries and thank yous',
          nextSceneId: 'secret_sorries_and_thank_yous',
          isSecret: true,
          unlocksMemoryId: 'ch7_sorries_thank_yous',
        ),
        StoryChoice(
          id: 'to_daily_meets',
          text: 'See where they found their peace',
          nextSceneId: 'daily_tapri_dates',
        ),
      ],
    ),

    'secret_sorries_and_thank_yous': StoryScene(
      id: 'secret_sorries_and_thank_yous',
      chapterLabel: 'HIDDEN MEMORY · PATIENCE',
      title: 'Trying For Each Other',
      backgroundAsset: 'assets/images/backgrounds/ch7_healing_together.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.calm,
      atmosphere: AtmosphereType.dust,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'A Lot of Sorries, A Lot of Thank Yous',
      lines: [
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text:
              'Neither of us is perfect. We mess up, we apologize, we thank each other for staying — and somehow that makes us stronger.',
        ),
        DialogueLine(
          text:
              'Those sorries were never weakness. They were proof that both of them cared enough to keep learning.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'from_sorries_to_tapri',
          text: 'Meet at the chai tapri',
          nextSceneId: 'daily_tapri_dates',
        ),
      ],
    ),

    'daily_tapri_dates': StoryScene(
      id: 'daily_tapri_dates',
      chapterLabel: 'CHAPTER 07 · DAILY DATES',
      title: 'Almost Every Day',
      backgroundAsset: 'assets/images/backgrounds/ch7_tapri_couple.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowPanRight,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'Soon, they started meeting almost a little too daily — and all their dates happened right there at that same chai tapri.',
        ),
        DialogueLine(
          text:
              'No matter how heavy the week had been, the moment they sat across from each other, everything else faded.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'feel_the_relief',
          text: 'Feel how the pain disappeared when they met',
          nextSceneId: 'free_of_pain',
        ),
      ],
    ),

    'free_of_pain': StoryScene(
      id: 'free_of_pain',
      chapterLabel: 'CHAPTER 07 · SAFE HAVEN',
      title: 'Free of Everything',
      backgroundAsset: 'assets/images/backgrounds/ch7_tapri_couple.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'When they met, they were free of everything — forgetting all the pain, all the noise, all the overthinking.',
        ),
        DialogueLine(
          text:
              'Him — a tall, handsome guy. Her — his small, cute, baby-type girl.',
        ),
        DialogueLine(
          speaker: 'Him',
          isThought: true,
          text: 'Just seeing her smile like that makes every hard day disappear.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'about_their_ages',
          text: 'See why 25 and 21 felt so right',
          nextSceneId: 'twentyfive_and_twentyone',
        ),
      ],
    ),

    'twentyfive_and_twentyone': StoryScene(
      id: 'twentyfive_and_twentyone',
      chapterLabel: 'CHAPTER 07 · 25 & 21',
      title: 'Needed For Each Other',
      backgroundAsset: 'assets/images/backgrounds/ch7_healing_together.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.calm,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowPanLeft,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'Their ages were 25 and 21 now — and somehow, that gap felt completely okay.',
        ),
        DialogueLine(
          text:
              'Almost like this exact age gap was needed for both of them. Because they were new for each other in every way that mattered.',
        ),
        DialogueLine(
          text:
              'He was coming out of his playboy phase. She was stepping out of every piece of toxicity she had survived. Together, the world finally felt right.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'secret_world_right',
          text: 'Hold onto that feeling where the world felt right',
          nextSceneId: 'secret_world_felt_right',
          isSecret: true,
          unlocksMemoryId: 'ch7_world_felt_right',
        ),
        StoryChoice(
          id: 'finish_ch7',
          text: 'Close Chapter Seven',
          nextSceneId: 'chapter_seven_end',
        ),
      ],
    ),

    'secret_world_felt_right': StoryScene(
      id: 'secret_world_felt_right',
      chapterLabel: 'HIDDEN MEMORY · HEALING',
      title: 'New For Each Other',
      backgroundAsset: 'assets/images/backgrounds/ch7_healing_together.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'When the World Felt Right',
      lines: [
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text:
              'He was leaving his old life behind, and I was leaving every toxic memory behind. For the first time, both of us were choosing something real.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'to_ch7_end',
          text: 'Continue',
          nextSceneId: 'chapter_seven_end',
        ),
      ],
    ),

    'chapter_seven_end': StoryScene(
      id: 'chapter_seven_end',
      chapterLabel: 'CHAPTER 07 · COMPLETE',
      title: 'Safe in Each Other',
      backgroundAsset: 'assets/images/backgrounds/ch7_tapri_couple.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'A lot of sorries, a lot of thank yous, and daily dates at their chai tapri where all the pain melted away.',
        ),
        DialogueLine(
          text:
              '25 and 21 — healing from different pasts, making the world feel right.',
        ),
      ],
    ),
  };
}
