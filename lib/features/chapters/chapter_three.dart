import '../../features/story/story_choice.dart';
import '../../features/story/story_scene.dart';
import 'chapter_model.dart';

class ChapterThree {
  static const String startSceneId = 'hello_still_there';

  static final ChapterModel chapter = ChapterModel(
    id: 'chapter_3',
    number: 3,
    title: 'The Return, Calls & Five-Hour Roads',
    subtitle: 'RECONNECTING · LATE DECEMBER 2025',
    monthLabel: 'LATE DECEMBER 2025',
    startSceneId: startSceneId,
    scenes: scenes,
    isUnlockedByDefault: true,
    coverAsset: 'assets/images/backgrounds/ch3_whatsapp_calls.jpg',
  );

  static const Map<String, StoryScene> scenes = {
    'hello_still_there': StoryScene(
      id: 'hello_still_there',
      chapterLabel: 'CHAPTER 03 · THE RETURN',
      title: 'Hello, Still There?',
      backgroundAsset: 'assets/images/backgrounds/ch2_december_silence.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.surprised,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.phoneNotification,
      lines: [
        DialogueLine(
          text:
              'After the quiet days of December, a message finally broke the silence.',
        ),
        DialogueLine(
          speaker: 'Him',
          text: 'Hello, still there?',
        ),
        DialogueLine(
          speaker: 'Her',
          text: 'Yes.',
        ),
        DialogueLine(
          text:
              'He asked what she was doing, and just like that, their conversations started up again.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'see_his_side',
          text: 'See what he was thinking at first',
          nextSceneId: 'he_thought_she_didnt_care',
        ),
      ],
    ),

    'he_thought_she_didnt_care': StoryScene(
      id: 'he_thought_she_didnt_care',
      chapterLabel: 'CHAPTER 03 · HIS PERSPECTIVE',
      title: 'What He Assumed',
      backgroundAsset: 'assets/images/backgrounds/ch2_talking_evening.jpg',
      presence: CharacterPresence.him,
      expression: CharacterExpression.thoughtful,
      atmosphere: AtmosphereType.dust,
      cameraMotion: CameraMotion.slowPanLeft,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          speaker: 'Him',
          isThought: true,
          text:
              'She replied so calmly... maybe she did not even care that I disappeared for a while.',
        ),
        DialogueLine(
          text:
              'He had no idea how much she had actually been overthinking during that silence.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'see_her_care',
          text: 'See how much she really cared',
          nextSceneId: 'she_asked_if_okay',
        ),
      ],
    ),

    'she_asked_if_okay': StoryScene(
      id: 'she_asked_if_okay',
      chapterLabel: 'CHAPTER 03 · HER CONCERN',
      title: 'She Cared Deep Down',
      backgroundAsset: 'assets/images/backgrounds/ch3_whatsapp_calls.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.calm,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'Deep down, she cared a lot. She gently asked him if everything was okay now.',
        ),
        DialogueLine(
          speaker: 'Him',
          text: 'Yes, everything is good now.',
        ),
        DialogueLine(
          text:
              'Hearing that lifted a quiet weight off her chest. And then, she did something that caught him completely off guard.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'ask_for_number',
          text: 'Ask for his phone number',
          nextSceneId: 'asked_for_number',
        ),
      ],
    ),

    'asked_for_number': StoryScene(
      id: 'asked_for_number',
      chapterLabel: 'CHAPTER 03 · THE SURPRISE',
      title: 'She Asked For My Number',
      backgroundAsset: 'assets/images/backgrounds/ch3_whatsapp_calls.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.surprised,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.phoneNotification,
      lines: [
        DialogueLine(
          text:
              'She asked for his number.',
        ),
        DialogueLine(
          speaker: 'Him',
          isThought: true,
          text:
              'Wait... she asked for my number?! What is this — is she in love or what?',
        ),
        DialogueLine(
          text:
              'He was genuinely shocked. Even though, at that stage, it was still friendship between them.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'secret_shock',
          text: 'Peek at him trying to act normal after that message',
          nextSceneId: 'secret_his_shock',
          isSecret: true,
          unlocksMemoryId: 'ch3_his_shock',
        ),
        StoryChoice(
          id: 'move_to_whatsapp',
          text: 'Move the chat over to WhatsApp',
          nextSceneId: 'whatsapp_and_calls',
        ),
      ],
    ),

    'secret_his_shock': StoryScene(
      id: 'secret_his_shock',
      chapterLabel: 'HIDDEN MEMORY · HIS REACTION',
      title: 'Trying to Play It Cool',
      backgroundAsset: 'assets/images/backgrounds/ch3_whatsapp_calls.jpg',
      presence: CharacterPresence.him,
      expression: CharacterExpression.surprised,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'The Moment She Asked For His Number',
      lines: [
        DialogueLine(
          speaker: 'Him',
          isThought: true,
          text:
              'Do not overreact. Act calm. It is just friendship right now... even if my heart just skipped a beat.',
        ),
        DialogueLine(
          text:
              'That single question quietly changed the whole rhythm of their days.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'to_whatsapp_from_secret',
          text: 'Continue to WhatsApp',
          nextSceneId: 'whatsapp_and_calls',
        ),
      ],
    ),

    'whatsapp_and_calls': StoryScene(
      id: 'whatsapp_and_calls',
      chapterLabel: 'CHAPTER 03 · WHATSAPP & CALLS',
      title: 'Voices Instead of Text',
      backgroundAsset: 'assets/images/backgrounds/ch3_whatsapp_calls.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowPanRight,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'What had begun on Snapchat and moved to Instagram had now grown onto WhatsApp.',
        ),
        DialogueLine(
          text:
              'Soon, texting was no longer enough. They started talking on calls — and they talked a lot.',
        ),
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text: 'Hearing his voice makes the whole day feel lighter.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'see_work_effort',
          text: 'See how he made time despite everything',
          nextSceneId: 'commute_and_effort',
        ),
      ],
    ),

    'commute_and_effort': StoryScene(
      id: 'commute_and_effort',
      chapterLabel: 'CHAPTER 03 · EFFORT',
      title: 'Five Hours on the Road',
      backgroundAsset: 'assets/images/backgrounds/ch3_five_hour_commute.jpg',
      presence: CharacterPresence.him,
      expression: CharacterExpression.calm,
      atmosphere: AtmosphereType.dust,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'His days were exhausting. He traveled two and a half hours to work, worked an eight-hour shift, and traveled two and a half hours back home.',
        ),
        DialogueLine(
          text:
              'Even while working and commuting five hours a day, he always made sure to take time and reply to her.',
        ),
        DialogueLine(
          speaker: 'Him',
          isThought: true,
          text: 'No matter how long the day is, talking to her never feels like effort.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'secret_commute',
          text: 'Remember the quiet devotion behind those replies',
          nextSceneId: 'secret_commute_effort',
          isSecret: true,
          unlocksMemoryId: 'ch3_five_hour_commute',
        ),
        StoryChoice(
          id: 'see_her_days',
          text: 'See how she spent those days too',
          nextSceneId: 'her_side_waiting',
        ),
      ],
    ),

    'secret_commute_effort': StoryScene(
      id: 'secret_commute_effort',
      chapterLabel: 'HIDDEN MEMORY · DEDICATION',
      title: 'Always Making Time',
      backgroundAsset: 'assets/images/backgrounds/ch3_five_hour_commute.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: '2.5 Hours Up, 2.5 Hours Down',
      lines: [
        DialogueLine(
          text:
              'Between long commutes and eight-hour workdays, people usually run out of energy for anyone.',
        ),
        DialogueLine(
          text:
              'Yet for her, he always found a minute — because she was already becoming someone he never wanted to leave waiting.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'to_her_side',
          text: 'Look at her side',
          nextSceneId: 'her_side_waiting',
        ),
      ],
    ),

    'her_side_waiting': StoryScene(
      id: 'her_side_waiting',
      chapterLabel: 'CHAPTER 03 · HER SIDE',
      title: 'Always There to Reply',
      backgroundAsset: 'assets/images/backgrounds/ch3_whatsapp_calls.jpg',
      presence: CharacterPresence.her,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowPanLeft,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'She did the exact same for him. Without a heavy workload at that time, she was always ready to text back and pick up his calls.',
        ),
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text: 'I really look forward to talking to him every single day now.',
        ),
        DialogueLine(
          text:
              'And just like that, the final days of December slipped away — and January was waiting right around the corner.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'end_ch3',
          text: 'Close Chapter Three',
          nextSceneId: 'chapter_three_end',
        ),
      ],
    ),

    'chapter_three_end': StoryScene(
      id: 'chapter_three_end',
      chapterLabel: 'CHAPTER 03 · COMPLETE',
      title: 'Right Before January',
      backgroundAsset: 'assets/images/backgrounds/ch3_whatsapp_calls.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'One "hello, still there?" brought them back. One phone number request shocked him. WhatsApp, late calls, and five-hour commutes could not slow them down.',
        ),
        DialogueLine(
          text:
              'December was ending — and January was about to begin.',
        ),
      ],
    ),
  };
}
