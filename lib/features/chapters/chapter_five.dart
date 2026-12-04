import '../../features/story/story_choice.dart';
import '../../features/story/story_scene.dart';
import 'chapter_model.dart';

class ChapterFive {
  static const String startSceneId = 'sharing_the_unshared';

  static final ChapterModel chapter = ChapterModel(
    id: 'chapter_5',
    number: 5,
    title: 'Confessions, The Beach & Patient Love',
    subtitle: 'FALLING DEEPLY · FEBRUARY',
    monthLabel: 'FEBRUARY',
    startSceneId: startSceneId,
    scenes: scenes,
    isUnlockedByDefault: true,
    coverAsset: 'assets/images/backgrounds/ch5_beach_night.jpg',
  );

  static const Map<String, StoryScene> scenes = {
    'sharing_the_unshared': StoryScene(
      id: 'sharing_the_unshared',
      chapterLabel: 'CHAPTER 05 · FEBRUARY',
      title: 'The Things Nobody Else Knew',
      backgroundAsset: 'assets/images/backgrounds/ch2_talking_evening.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.calm,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(text: 'By February, they were deeply in love.'),
        DialogueLine(
          text: 'She told him about her past. He told her about his. Both of them began sharing the parts of themselves they never shared with anyone else — just so they could truly feel each other.',
        ),
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text: 'For the first time, opening up does not feel scary or wrong. Sharing with him just feels safe.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'to_drunk_text',
          text: 'Follow them into the late nights of February',
          nextSceneId: 'drunk_i_love_you',
        ),
      ],
    ),

    'drunk_i_love_you': StoryScene(
      id: 'drunk_i_love_you',
      chapterLabel: 'CHAPTER 05 · LATE NIGHT',
      title: 'Three Words in the Dark',
      backgroundAsset: 'assets/images/backgrounds/ch1_phone_night.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.surprised,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.phoneNotification,
      lines: [
        DialogueLine(
          text: 'One night when he was drunk, the truth slipped right past his guard.',
        ),
        DialogueLine(speaker: 'Him', text: 'I love you.'),
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text: 'He actually said it... even if he is drunk right now, my heart heard every word.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'see_morning',
          text: 'See what he said the next morning',
          nextSceneId: 'morning_excuse',
        ),
      ],
    ),

    'morning_excuse': StoryScene(
      id: 'morning_excuse',
      chapterLabel: 'CHAPTER 05 · THE MORNING AFTER',
      title: 'Afraid to Lose Her',
      backgroundAsset: 'assets/images/backgrounds/ch5_morning_light.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.thoughtful,
      atmosphere: AtmosphereType.dust,
      cameraMotion: CameraMotion.slowPanLeft,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text: 'When morning came, fear caught up with him — he was terrified that being too honest might make him lose her.',
        ),
        DialogueLine(
          speaker: 'Him',
          text: 'It was just a drunk text, don’t worry about it.',
        ),
        DialogueLine(
          text: 'Yet deep down, both of them knew something was right in all of this. They kept talking back to back — and whenever he drank, those same three words kept finding their way back to her screen.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'see_his_friends',
          text: 'See what he told his friends and the ocean',
          nextSceneId: 'beach_and_friends',
        ),
        StoryChoice(
          id: 'see_her_bestie',
          text: 'See what she told her best friend',
          nextSceneId: 'her_bestie_side',
        ),
      ],
    ),

    'beach_and_friends': StoryScene(
      id: 'beach_and_friends',
      chapterLabel: 'CHAPTER 05 · ON THE BEACH',
      title: 'I Want to Marry Her',
      backgroundAsset: 'assets/images/backgrounds/ch5_beach_night.jpg',
      presence: CharacterPresence.him,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.slowPanRight,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text: 'He could not keep it inside anymore. He started telling his friends that he was in love — that she was the one he wanted to marry.',
        ),
        DialogueLine(
          text: 'And on the beach, facing the open waves, he screamed it out loud:',
        ),
        DialogueLine(speaker: 'Him', text: 'I want to marry her!'),
      ],
      choices: [
        StoryChoice(
          id: 'secret_beach',
          text: 'Hold onto that memory on the beach',
          nextSceneId: 'secret_beach_scream',
          isSecret: true,
          unlocksMemoryId: 'ch5_beach_scream',
        ),
        StoryChoice(
          id: 'to_her_bestie',
          text: 'See what was happening on her side',
          nextSceneId: 'her_bestie_side',
        ),
      ],
    ),

    'secret_beach_scream': StoryScene(
      id: 'secret_beach_scream',
      chapterLabel: 'HIDDEN MEMORY · THE OCEAN HEARD IT',
      title: 'Loud Enough For the Waves',
      backgroundAsset: 'assets/images/backgrounds/ch5_beach_night.jpg',
      presence: CharacterPresence.him,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'Screamed on the Beach',
      lines: [
        DialogueLine(
          text: 'In front of the ocean and his friends, there was no hiding it anymore — he wanted a whole future with her.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'from_beach_to_bestie',
          text: 'Look at her side',
          nextSceneId: 'her_bestie_side',
        ),
      ],
    ),

    'her_bestie_side': StoryScene(
      id: 'her_bestie_side',
      chapterLabel: 'CHAPTER 05 · HER CONFESSION',
      title: 'Telling Her Bestie',
      backgroundAsset: 'assets/images/backgrounds/ch5_morning_light.jpg',
      presence: CharacterPresence.her,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(text: 'She felt the exact same way.'),
        DialogueLine(
          text: 'She told her bestie the truth she had been carrying in her heart — that she was in love with him.',
        ),
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text: 'I know we are taking it slow... but I really am in love with him.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'secret_bestie',
          text: 'Remember how calm her heart felt saying it out loud',
          nextSceneId: 'secret_bestie_confession',
          isSecret: true,
          unlocksMemoryId: 'ch5_bestie_confession',
        ),
        StoryChoice(
          id: 'to_patient_love',
          text: 'See how they protected what they had',
          nextSceneId: 'patient_love',
        ),
      ],
    ),

    'secret_bestie_confession': StoryScene(
      id: 'secret_bestie_confession',
      chapterLabel: 'HIDDEN MEMORY · HER BESTIE KNEW',
      title: 'Safe to Say It',
      backgroundAsset: 'assets/images/backgrounds/ch5_morning_light.jpg',
      presence: CharacterPresence.her,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'She Told Her Bestie',
      lines: [
        DialogueLine(
          text: 'After months of guarding herself from past hurt, admitting to her best friend that she was in love felt like finally breathing freely again.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'from_bestie_to_patient',
          text: 'Continue',
          nextSceneId: 'patient_love',
        ),
      ],
    ),

    'patient_love': StoryScene(
      id: 'patient_love',
      chapterLabel: 'CHAPTER 05 · PATIENCE',
      title: 'Protecting What They Had',
      backgroundAsset: 'assets/images/backgrounds/ch5_morning_light.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.calm,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text: 'Even knowing they were in love, neither of them rushed to label or force things.',
        ),
        DialogueLine(
          text: 'He was still carrying past heartbreaks and his own toxicity, not quite ready for an official relationship yet.',
        ),
        DialogueLine(
          text: 'So both of them stayed calm and patient — choosing not to break something so rare just to rush a title.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'finish_ch5',
          text: 'Close Chapter Five',
          nextSceneId: 'chapter_five_end',
        ),
      ],
    ),

    'chapter_five_end': StoryScene(
      id: 'chapter_five_end',
      chapterLabel: 'CHAPTER 05 · COMPLETE',
      title: 'February in Love',
      backgroundAsset: 'assets/images/backgrounds/ch5_beach_night.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text: 'Unspoken pasts shared without fear. Drunk confessions followed by careful mornings. A promise screamed on a beach, and a quiet confession to a best friend.',
        ),
        DialogueLine(
          text: 'They were in love — patient, gentle, and holding onto each other through February.',
        ),
      ],
    ),
  };
}
