import '../../features/story/story_choice.dart';
import '../../features/story/story_scene.dart';
import 'chapter_model.dart';

class ChapterTen {
  static const String startSceneId = 'tapri_ego_clash';

  static final ChapterModel chapter = ChapterModel(
    id: 'chapter_10',
    number: 10,
    title: 'Broken Ego, Quiet Tracks & Choosing Us',
    subtitle: 'THE STORM · PART II',
    monthLabel: 'THE STORM · PART II',
    startSceneId: startSceneId,
    scenes: scenes,
    isUnlockedByDefault: true,
    coverAsset: 'assets/images/backgrounds/ch10_tapri_argument.jpg',
  );

  static const Map<String, StoryScene> scenes = {
    'tapri_ego_clash': StoryScene(
      id: 'tapri_ego_clash',
      chapterLabel: 'CHAPTER 10 · AT THE TAPRI',
      title: 'Anger & Ego',
      backgroundAsset: 'assets/images/backgrounds/ch10_tapri_argument.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.thoughtful,
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'They met at the exact same chai tapri where their love story had once become official.',
        ),
        DialogueLine(
          text:
              'Only this time, there was no blushing over warm chai. Both of them were angry. Both of them were guarding their own ego.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'hear_the_fight',
          text: 'Step into the argument',
          nextSceneId: 'words_like_a_lie',
        ),
      ],
    ),

    'words_like_a_lie': StoryScene(
      id: 'words_like_a_lie',
      chapterLabel: 'CHAPTER 10 · THE BREAKING POINT',
      title: 'When Everything Felt Like a Lie',
      backgroundAsset: 'assets/images/backgrounds/ch10_tapri_argument.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.surprised,
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.slowPanLeft,
      transition: SceneTransitionType.shake,
      lines: [
        DialogueLine(
          text:
              'In the heat of the fight, she said something so wrong that it cut straight through him — making him feel as if everything, all their love, had been nothing but a lie.',
        ),
        DialogueLine(
          text:
              'In her own mind, she believed she was standing her ground as the better person — yet in that moment, he could not see it at all.',
        ),
        DialogueLine(
          speaker: 'Him',
          isThought: true,
          text: 'If all of that was a lie... then there is nothing left here.',
        ),
        DialogueLine(
          text:
              'He ended it right there and walked away.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'follow_him_away',
          text: 'Follow where he went alone',
          nextSceneId: 'quiet_by_the_tracks',
        ),
      ],
    ),

    'quiet_by_the_tracks': StoryScene(
      id: 'quiet_by_the_tracks',
      chapterLabel: 'CHAPTER 10 · ALONE IN THE DARK',
      title: 'By the Train Tracks',
      backgroundAsset: 'assets/images/backgrounds/ch10_tracks_peace.jpg',
      presence: CharacterPresence.him,
      expression: CharacterExpression.thoughtful,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'Carrying dark, suicidal thoughts and a chest too heavy to bear, he walked out to the train tracks.',
        ),
        DialogueLine(
          text:
              'It was a place he had gone before — strangely, just sitting there beside the quiet steel rails brought him a strange kind of stillness and peace.',
        ),
        DialogueLine(
          text:
              'And then, his phone started ringing. It was her.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'secret_she_knew',
          text: 'See what she knew in her heart when she called',
          nextSceneId: 'secret_she_knew_him',
          isSecret: true,
          unlocksMemoryId: 'ch10_she_knew_him',
        ),
        StoryChoice(
          id: 'answer_the_call',
          text: 'Answer her call',
          nextSceneId: 'the_long_call',
        ),
      ],
    ),

    'secret_she_knew_him': StoryScene(
      id: 'secret_she_knew_him',
      chapterLabel: 'HIDDEN MEMORY · UNDERSTANDING',
      title: 'She Knew Him Too Well',
      backgroundAsset: 'assets/images/backgrounds/ch10_tracks_peace.jpg',
      presence: CharacterPresence.her,
      expression: CharacterExpression.thoughtful,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'The Call That Found Him',
      lines: [
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text:
              'I know he goes to those tracks when he just wants peace and silence. He is not going to die — he is hurting, and I am not leaving him alone there.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'from_known_to_call',
          text: 'Answer the call',
          nextSceneId: 'the_long_call',
        ),
      ],
    ),

    'the_long_call': StoryScene(
      id: 'the_long_call',
      chapterLabel: 'CHAPTER 10 · THE CALL',
      title: 'Fighting Through the Hurt',
      backgroundAsset: 'assets/images/backgrounds/ch10_tracks_peace.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.thoughtful,
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.slowPanRight,
      transition: SceneTransitionType.phoneNotification,
      lines: [
        DialogueLine(
          text:
              'On that call, neither of them held back. They fought a lot — and then fought some more, letting out every ounce of anger and pain.',
        ),
        DialogueLine(
          text:
              'Until finally, beneath all the shouting and pride, exhaustion gave way to honesty.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'hear_apologies',
          text: 'Hear what they finally said to each other',
          nextSceneId: 'both_said_sorry',
        ),
      ],
    ),

    'both_said_sorry': StoryScene(
      id: 'both_said_sorry',
      chapterLabel: 'CHAPTER 10 · EMPATHY',
      title: 'I’m Sorry',
      backgroundAsset: 'assets/images/backgrounds/ch10_tracks_peace.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.calm,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          speaker: 'Her',
          text: 'I am sorry.',
        ),
        DialogueLine(
          text:
              'Part of him was still angry over what she had said at the tapri. Yet deep down, he knew the truth: she had only reacted out of how deeply hurt she felt seeing him go out with another girl.',
        ),
        DialogueLine(
          speaker: 'Him',
          text: 'I am sorry too.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'secret_chose_each_other',
          text: 'Hold onto what it took to forgive and stay',
          nextSceneId: 'secret_choosing_each_other',
          isSecret: true,
          unlocksMemoryId: 'ch10_choosing_each_other',
        ),
        StoryChoice(
          id: 'finish_ch10',
          text: 'Close Chapter Ten',
          nextSceneId: 'chapter_ten_end',
        ),
      ],
    ),

    'secret_choosing_each_other': StoryScene(
      id: 'secret_choosing_each_other',
      chapterLabel: 'HIDDEN MEMORY · RESILIENCE',
      title: 'Hard to Accept, Harder to Leave',
      backgroundAsset: 'assets/images/backgrounds/ch7_healing_together.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.calm,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'Still Choosing Each Other',
      lines: [
        DialogueLine(
          text:
              'Nothing about that night was easy to accept. The hurt was real on both sides — yet love was still stronger than their ego.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'to_ch10_end',
          text: 'Continue',
          nextSceneId: 'chapter_ten_end',
        ),
      ],
    ),

    'chapter_ten_end': StoryScene(
      id: 'chapter_ten_end',
      chapterLabel: 'CHAPTER 10 · COMPLETE',
      title: 'They Chose Each Other',
      backgroundAsset: 'assets/images/backgrounds/ch7_healing_together.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.calm,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'Everything was hard to accept. Both of them had been bruised by anger, ego, and fear.',
        ),
        DialogueLine(
          text:
              'Yet when the storm settled, they both looked past the hurt — and still chose each other.',
        ),
      ],
    ),
  };
}
