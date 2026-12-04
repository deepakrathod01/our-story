import '../../features/story/story_choice.dart';
import '../../features/story/story_scene.dart';
import 'chapter_model.dart';

class ChapterTwelve {
  static const String startSceneId = 'the_dream_and_phone';

  static final ChapterModel chapter = ChapterModel(
    id: 'chapter_12',
    number: 12,
    title: 'The Terrifying Fight & Three Days of Tears',
    subtitle: 'THE HARDEST STORM · PART I',
    monthLabel: 'THE HARDEST STORM',
    startSceneId: startSceneId,
    scenes: scenes,
    isUnlockedByDefault: true,
    coverAsset: 'assets/images/backgrounds/ch12_silent_heartbreak.jpg',
  );

  static const Map<String, StoryScene> scenes = {
    'the_dream_and_phone': StoryScene(
      id: 'the_dream_and_phone',
      chapterLabel: 'CHAPTER 12 · THE DREAM',
      title: 'A Heavy Feeling',
      backgroundAsset: 'assets/images/backgrounds/ch10_tapri_argument.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.thoughtful,
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'Then came the most terrifying fight of their entire relationship.',
        ),
        DialogueLine(
          text:
              'It began with a dream — he dreamed that she still had her ex’s photos in her gallery. When they met, he opened up and told her about his overthinking.',
        ),
        DialogueLine(
          text:
              'Not believing she had anything in her phone at all, she handed it to him without hesitation.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'check_phone',
          text: 'Look through the phone',
          nextSceneId: 'found_in_chat',
        ),
      ],
    ),

    'found_in_chat': StoryScene(
      id: 'found_in_chat',
      chapterLabel: 'CHAPTER 12 · SIX MONTHS AGO',
      title: 'Silent Breakdown',
      backgroundAsset: 'assets/images/backgrounds/ch12_silent_heartbreak.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.surprised,
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.shake,
      lines: [
        DialogueLine(
          text:
              'Inside her friend’s chat, he found them — old photos shared six months earlier, along with a message asking her friend to keep them forever because they held her love and memories, and saying her new boyfriend had anger issues.',
        ),
        DialogueLine(
          text:
              'He did have anger issues, though he had never once shown that anger to her. Seeing those words and photos shattered him.',
        ),
        DialogueLine(
          text:
              'He did not yell. He did not cry. He went completely silent, confused, and deeply hurt.',
        ),
        DialogueLine(
          speaker: 'Her',
          text: 'I swear I forgot! I really forgot those were even there!',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'secret_silent_hurt',
          text: 'Feel what was breaking inside his silence',
          nextSceneId: 'secret_his_silent_break',
          isSecret: true,
          unlocksMemoryId: 'ch12_his_silent_break',
        ),
        StoryChoice(
          id: 'hear_his_decision',
          text: 'Hear what he decided in that hurt',
          nextSceneId: 'gentleman_drop_home',
        ),
      ],
    ),

    'secret_his_silent_break': StoryScene(
      id: 'secret_his_silent_break',
      chapterLabel: 'HIDDEN MEMORY · SILENT PAIN',
      title: 'Unable to Hear Anything',
      backgroundAsset: 'assets/images/backgrounds/ch12_silent_heartbreak.jpg',
      presence: CharacterPresence.him,
      expression: CharacterExpression.thoughtful,
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'When Silence Hurts More Than Anger',
      lines: [
        DialogueLine(
          speaker: 'Him',
          isThought: true,
          text:
              'Even knowing it was from six months ago... reading those words felt like betrayal. My chest is completely numb.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'from_silent_to_drop',
          text: 'Continue',
          nextSceneId: 'gentleman_drop_home',
        ),
      ],
    ),

    'gentleman_drop_home': StoryScene(
      id: 'gentleman_drop_home',
      chapterLabel: 'CHAPTER 12 · GOODBYE',
      title: 'I Will Drop You Home',
      backgroundAsset: 'assets/images/backgrounds/ch12_dropping_her_home.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.thoughtful,
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.slowPanLeft,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'To him, it felt like cheating — and he decided to break up right there. She cried and begged, repeating that she truly did not know, but he could not hear a word.',
        ),
        DialogueLine(
          text:
              'Yet even through his hurt, he stayed a gentleman.',
        ),
        DialogueLine(
          speaker: 'Him',
          text:
              'I came here with you. I will drop you home. And you should go now.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'after_going_home',
          text: 'See what happened after they reached home',
          nextSceneId: 'crying_alone',
        ),
      ],
    ),

    'crying_alone': StoryScene(
      id: 'crying_alone',
      chapterLabel: 'CHAPTER 12 · THREE DAYS',
      title: 'Pulling Away & Holding On',
      backgroundAsset: 'assets/images/backgrounds/ch2_december_silence.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.thoughtful,
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'He told her he was okay, even though he was falling apart. Once alone, she cried — and he cried too.',
        ),
        DialogueLine(
          text:
              'For three straight days, the same heartbreaking cycle repeated. He would try to leave; she would cry so much every day that he felt terrible and could not stop himself from holding her again.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'secret_three_days',
          text: 'Look into those three agonizing days',
          nextSceneId: 'secret_three_days_cycle',
          isSecret: true,
          unlocksMemoryId: 'ch12_three_days_cycle',
        ),
        StoryChoice(
          id: 'into_fourth_day',
          text: 'Step into the fourth day',
          nextSceneId: 'fourth_day_cliffhanger',
        ),
      ],
    ),

    'secret_three_days_cycle': StoryScene(
      id: 'secret_three_days_cycle',
      chapterLabel: 'HIDDEN MEMORY · THREE DAYS',
      title: 'Could Not Bear Her Tears',
      backgroundAsset: 'assets/images/backgrounds/ch2_december_silence.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.thoughtful,
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'Three Days of Tears',
      lines: [
        DialogueLine(
          text:
              'No matter how firmly he told himself to walk away, the moment her tears fell, every wall inside him softened — because hurting her hurt him just as much.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'from_cycle_to_fourth',
          text: 'Move to the fourth day',
          nextSceneId: 'fourth_day_cliffhanger',
        ),
      ],
    ),

    'fourth_day_cliffhanger': StoryScene(
      id: 'fourth_day_cliffhanger',
      chapterLabel: 'CHAPTER 12 · TO BE CONTINUED',
      title: 'The Fourth Day',
      backgroundAsset: 'assets/images/backgrounds/ch12_dropping_her_home.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.surprised,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.shake,
      lines: [
        DialogueLine(
          text:
              'And then came the fourth day.',
        ),
        DialogueLine(
          text:
              'Something so bad happened that fear swallowed everything else — leaving him terrified that he might never find her again.',
        ),
        DialogueLine(
          text:
              'To be continued...',
        ),
      ],
    ),
  };
}
