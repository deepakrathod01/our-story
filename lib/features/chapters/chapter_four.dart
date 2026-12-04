import '../../features/story/story_choice.dart';
import '../../features/story/story_scene.dart';
import 'chapter_model.dart';

class ChapterFour {
  static const String startSceneId = 'the_fight_and_plan';

  static final ChapterModel chapter = ChapterModel(
    id: 'chapter_4',
    number: 4,
    title: 'The Ice Cream Parlour & Stopped Time',
    subtitle: 'FIRST MEETING · JANUARY',
    monthLabel: 'JANUARY',
    startSceneId: startSceneId,
    scenes: scenes,
    isUnlockedByDefault: true,
    coverAsset: 'assets/images/backgrounds/ch3_whatsapp_calls.jpg',
  );

  static const Map<String, StoryScene> scenes = {
    'the_fight_and_plan': StoryScene(
      id: 'the_fight_and_plan',
      chapterLabel: 'CHAPTER 04 · JANUARY',
      title: 'After the Fight',
      backgroundAsset: 'assets/images/backgrounds/ch3_whatsapp_calls.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.thoughtful,
      atmosphere: AtmosphereType.dust,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'January arrived — and even before they met in person, they had a fight.',
        ),
        DialogueLine(
          text:
              'Yet somehow, instead of pushing them apart, talking through it only made them want to see each other for real.',
        ),
        DialogueLine(
          speaker: 'Her',
          text: 'Let’s meet.',
        ),
        DialogueLine(
          speaker: 'Him',
          text: 'Yes. Let’s meet.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'go_to_parlour',
          text: 'Head to the ice cream parlour',
          nextSceneId: 'ice_cream_parlour',
        ),
      ],
    ),

    'ice_cream_parlour': StoryScene(
      id: 'ice_cream_parlour',
      chapterLabel: 'CHAPTER 04 · THE FIRST MEET',
      title: 'Waiting at the Table',
      backgroundAsset: 'assets/images/backgrounds/ch3_whatsapp_calls.jpg',
      presence: CharacterPresence.her,
      expression: CharacterExpression.calm,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowPanRight,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'The day finally came. She was sitting inside an ice cream parlour, waiting for him.',
        ),
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text:
              'After all those texts, calls, and childhood memories... he is actually walking through that door in a minute.',
        ),
        DialogueLine(
          text:
              'And then, he arrived — and saw her sitting there.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'see_first_glance',
          text: 'See the exact moment their eyes met',
          nextSceneId: 'first_glance',
        ),
      ],
    ),

    'first_glance': StoryScene(
      id: 'first_glance',
      chapterLabel: 'CHAPTER 04 · FIRST GLANCE',
      title: 'Time Stopped',
      backgroundAsset: 'assets/images/backgrounds/ch3_whatsapp_calls.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.surprised,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'At first glance, she looked mature — even a little rough around the edges, just like she truly was.',
        ),
        DialogueLine(
          text:
              'Yet the longer he looked at her, the softer his heart felt — like she was someone so precious he only wanted to protect.',
        ),
        DialogueLine(
          speaker: 'Him',
          isThought: true,
          text: 'I have to make her mine.',
        ),
        DialogueLine(
          text:
              'Every other voice in the parlour blurred into silence. Only her voice existed.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'secret_time_stop',
          text: 'Stay in that moment where everything else faded',
          nextSceneId: 'secret_time_stopped',
          isSecret: true,
          unlocksMemoryId: 'ch4_time_stopped',
        ),
        StoryChoice(
          id: 'hear_them_talk',
          text: 'Listen as he spoke to her',
          nextSceneId: 'the_blush',
        ),
      ],
    ),

    'secret_time_stopped': StoryScene(
      id: 'secret_time_stopped',
      chapterLabel: 'HIDDEN MEMORY · FROZEN IN TIME',
      title: 'Only Her Voice',
      backgroundAsset: 'assets/images/backgrounds/ch3_whatsapp_calls.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'When Every Other Voice Blurred',
      lines: [
        DialogueLine(
          text:
              'A crowded room can feel completely empty when the right person is sitting across from you.',
        ),
        DialogueLine(
          speaker: 'Him',
          isThought: true,
          text: 'This is the one. The exact girl I always wanted to be with.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'return_to_blush',
          text: 'Watch her reaction',
          nextSceneId: 'the_blush',
        ),
      ],
    ),

    'the_blush': StoryScene(
      id: 'the_blush',
      chapterLabel: 'CHAPTER 04 · THE BLUSH',
      title: 'Completely Blushing',
      backgroundAsset: 'assets/images/backgrounds/ch3_whatsapp_calls.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowPanLeft,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'He talked to her so politely, with a warmth that caught her completely off guard.',
        ),
        DialogueLine(
          text:
              'A girl who had never let anyone in like this before — who always kept her guard up — was sitting right there, completely blushing in front of him.',
        ),
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text: 'Why is my face getting so warm... why is he so gentle?',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'end_first_meet',
          text: 'See how their first meeting ended',
          nextSceneId: 'ice_cream_treat',
        ),
      ],
    ),

    'ice_cream_treat': StoryScene(
      id: 'ice_cream_treat',
      chapterLabel: 'CHAPTER 04 · THE TREAT',
      title: 'Her Treat, His Money',
      backgroundAsset: 'assets/images/backgrounds/ch3_whatsapp_calls.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.dust,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'Their first meeting ended with an ice cream treat from her.',
        ),
        DialogueLine(
          text:
              'Well... technically from her — even though the money was his.',
        ),
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text: 'Okay, that was honestly adorable.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'secret_bill',
          text: 'Laugh over that little ice cream detail',
          nextSceneId: 'secret_ice_cream_bill',
          isSecret: true,
          unlocksMemoryId: 'ch4_ice_cream_treat',
        ),
        StoryChoice(
          id: 'after_first_meet',
          text: 'See what happened after that day',
          nextSceneId: 'meeting_often',
        ),
      ],
    ),

    'secret_ice_cream_bill': StoryScene(
      id: 'secret_ice_cream_bill',
      chapterLabel: 'HIDDEN MEMORY · SWEET & FUNNY',
      title: 'The Best Kind of Treat',
      backgroundAsset: 'assets/images/backgrounds/ch3_whatsapp_calls.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'Her Treat, His Wallet',
      lines: [
        DialogueLine(
          text:
              'Years later, some memories stay funny no matter how many times you tell them — like the very first ice cream treat she gave him, paid out of his own pocket.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'to_meeting_often',
          text: 'Continue into the rest of January',
          nextSceneId: 'meeting_often',
        ),
      ],
    ),

    'meeting_often': StoryScene(
      id: 'meeting_often',
      chapterLabel: 'CHAPTER 04 · EVERYTHING NEW AGAIN',
      title: 'Whenever They Felt Like It',
      backgroundAsset: 'assets/images/backgrounds/ch2_talking_evening.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'After that day, everything felt new again.',
        ),
        DialogueLine(
          text:
              'Whenever either of them felt anything — happy, stressed, or just wanting company — they would meet each other and talk for hours.',
        ),
        DialogueLine(
          text:
              'Slowly, effortlessly, January gave way to February — in the loveliest way.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'finish_ch4',
          text: 'Close Chapter Four',
          nextSceneId: 'chapter_four_end',
        ),
      ],
    ),

    'chapter_four_end': StoryScene(
      id: 'chapter_four_end',
      chapterLabel: 'CHAPTER 04 · COMPLETE',
      title: 'Into February',
      backgroundAsset: 'assets/images/backgrounds/ch2_talking_evening.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'An ice cream parlour. A quiet room where only her voice mattered. A girl who never let anyone in, blushing softly. And an ice cream treat paid with his money.',
        ),
        DialogueLine(
          text:
              'Everything felt brand new again — and February was waiting.',
        ),
      ],
    ),
  };
}
