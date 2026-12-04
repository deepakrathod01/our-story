import '../../features/story/story_choice.dart';
import '../../features/story/story_scene.dart';
import 'chapter_model.dart';

class ChapterFourteen {
  static const String startSceneId = 'refusing_to_leave';

  static final ChapterModel chapter = ChapterModel(
    id: 'chapter_14',
    number: 14,
    title: 'A Fragile Restart & His Best Birthday',
    subtitle: 'NEW BEGINNING · HIS BIRTHDAY',
    monthLabel: 'HIS BIRTHDAY',
    startSceneId: startSceneId,
    scenes: scenes,
    isUnlockedByDefault: true,
    coverAsset: 'assets/images/backgrounds/ch14_birthday_hotel.jpg',
  );

  static const Map<String, StoryScene> scenes = {
    'refusing_to_leave': StoryScene(
      id: 'refusing_to_leave',
      chapterLabel: 'CHAPTER 14 · HOLDING ON',
      title: 'Not Ready to Leave',
      backgroundAsset: 'assets/images/backgrounds/ch13_mandir_hug.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.thoughtful,
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'Even after the temple, the storm did not clear in a single hour. He cried, and she still did not listen at first — they fought a lot, and she tried to end everything between them.',
        ),
        DialogueLine(
          text:
              'But this time, he was not ready to leave. He knew he had made a terrible mistake, made her cry so much, and said so many wrong things.',
        ),
        DialogueLine(
          text:
              'He stayed, owned his mistakes, and eventually, they both agreed to begin again.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'secret_staying',
          text: 'See why he refused to give up on them',
          nextSceneId: 'secret_not_leaving',
          isSecret: true,
          unlocksMemoryId: 'ch14_not_leaving',
        ),
        StoryChoice(
          id: 'to_fragile_restart',
          text: 'Step into the restart',
          nextSceneId: 'fragile_restart',
        ),
      ],
    ),

    'secret_not_leaving': StoryScene(
      id: 'secret_not_leaving',
      chapterLabel: 'HIDDEN MEMORY · ACCOUNTABILITY',
      title: 'Staying Through the Storm',
      backgroundAsset: 'assets/images/backgrounds/ch13_mandir_hug.jpg',
      presence: CharacterPresence.him,
      expression: CharacterExpression.thoughtful,
      atmosphere: AtmosphereType.dust,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'This Time, He Stayed',
      lines: [
        DialogueLine(
          speaker: 'Him',
          isThought: true,
          text:
              'I hurt her. I cannot just walk away and leave her carrying that pain. If there is even a small chance to fix us, I am staying.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'from_stay_to_restart',
          text: 'Continue',
          nextSceneId: 'fragile_restart',
        ),
      ],
    ),

    'fragile_restart': StoryScene(
      id: 'fragile_restart',
      chapterLabel: 'CHAPTER 14 · FRAGILE',
      title: 'Hard to Start Again',
      backgroundAsset: 'assets/images/backgrounds/ch2_december_silence.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.thoughtful,
      atmosphere: AtmosphereType.dust,
      cameraMotion: CameraMotion.slowPanLeft,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'Starting over was not easy. There were lingering trust issues, bruised self-respect, and quiet doubts that made everything feel heavy and fragile.',
        ),
        DialogueLine(
          text:
              'Every step forward felt delicate — until the best thing happened.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'to_birthday',
          text: 'Turn the page to his birthday',
          nextSceneId: 'his_birthday_arrives',
        ),
      ],
    ),

    'his_birthday_arrives': StoryScene(
      id: 'his_birthday_arrives',
      chapterLabel: 'CHAPTER 14 · HIS BIRTHDAY',
      title: 'A Room For Two',
      backgroundAsset: 'assets/images/backgrounds/ch14_birthday_hotel.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowPanRight,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'His birthday arrived. He booked a hotel room so they could finally have quiet time away from all the noise and past hurt.',
        ),
        DialogueLine(
          text:
              'Inside that cozy room, they ate together, laughed, had fun together, and slept peacefully side by side.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'feel_birthday_joy',
          text: 'Feel how everything restarted like brand new',
          nextSceneId: 'best_birthday_ever',
        ),
      ],
    ),

    'best_birthday_ever': StoryScene(
      id: 'best_birthday_ever',
      chapterLabel: 'CHAPTER 14 · PURE HAPPINESS',
      title: 'The Best Birthday of His Life',
      backgroundAsset: 'assets/images/backgrounds/ch14_birthday_hotel.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'It felt as if everything between them had restarted cleanly — fresh, warm, and brand new.',
        ),
        DialogueLine(
          text:
              'It was the best day of his life. The best birthday of his life.',
        ),
        DialogueLine(
          text:
              'Because this time, after so many years of heavy birthdays... he did not cry. He was genuinely happy.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'secret_birthday_smile',
          text: 'Hold onto that birthday smile',
          nextSceneId: 'secret_happy_birthday',
          isSecret: true,
          unlocksMemoryId: 'ch14_happy_birthday',
        ),
        StoryChoice(
          id: 'finish_ch14',
          text: 'Close Chapter Fourteen',
          nextSceneId: 'chapter_fourteen_end',
        ),
      ],
    ),

    'secret_happy_birthday': StoryScene(
      id: 'secret_happy_birthday',
      chapterLabel: 'HIDDEN MEMORY · NO TEARS THIS TIME',
      title: 'Happy After So Long',
      backgroundAsset: 'assets/images/backgrounds/ch14_birthday_hotel.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'A Birthday Without Tears',
      lines: [
        DialogueLine(
          speaker: 'Him',
          isThought: true,
          text:
              'Usually birthdays just make me feel alone. With her here, laughing and eating with me, I finally know what a happy birthday feels like.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'to_ch14_end',
          text: 'Continue',
          nextSceneId: 'chapter_fourteen_end',
        ),
      ],
    ),

    'chapter_fourteen_end': StoryScene(
      id: 'chapter_fourteen_end',
      chapterLabel: 'CHAPTER 14 · COMPLETE',
      title: 'Brand New Again',
      backgroundAsset: 'assets/images/backgrounds/ch14_birthday_hotel.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'From a fragile, bruised restart to the best birthday of his life — where all the heaviness lifted and everything felt new again.',
        ),
      ],
    ),
  };
}
