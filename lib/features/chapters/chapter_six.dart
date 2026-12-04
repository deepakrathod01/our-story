import '../../features/story/story_choice.dart';
import '../../features/story/story_scene.dart';
import 'chapter_model.dart';

class ChapterSix {
  static const String startSceneId = 'march_strongest_feelings';

  static final ChapterModel chapter = ChapterModel(
    id: 'chapter_6',
    number: 6,
    title: 'The Chai Tapri & "Yes, I Love You"',
    subtitle: 'OFFICIAL BEGINNING · MARCH',
    monthLabel: 'MARCH',
    startSceneId: startSceneId,
    scenes: scenes,
    isUnlockedByDefault: true,
    coverAsset: 'assets/images/backgrounds/ch6_chai_tapri.jpg',
  );

  static const Map<String, StoryScene> scenes = {
    'march_strongest_feelings': StoryScene(
      id: 'march_strongest_feelings',
      chapterLabel: 'CHAPTER 06 · MARCH',
      title: 'Stronger Than Ever',
      backgroundAsset: 'assets/images/backgrounds/ch5_morning_light.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'After February, March arrived — and their feelings were stronger than they had ever been.',
        ),
        DialogueLine(
          text:
              'After all the mild conversations, the hidden secrets only they knew, and the small, unnoticed "I love you"s tucked between ordinary days... neither of them could hold it back anymore.',
        ),
        DialogueLine(
          text:
              'They decided it was time to ask each other out for real.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'secret_small_love_yous',
          text: 'Remember those small, unnoticed "I love you"s',
          nextSceneId: 'secret_unnoticed_love_yous',
          isSecret: true,
          unlocksMemoryId: 'ch6_unnoticed_love_yous',
        ),
        StoryChoice(
          id: 'to_chai_tapri',
          text: 'Go to the date she fixed',
          nextSceneId: 'chai_tapri_date',
        ),
      ],
    ),

    'secret_unnoticed_love_yous': StoryScene(
      id: 'secret_unnoticed_love_yous',
      chapterLabel: 'HIDDEN MEMORY · BETWEEN THE LINES',
      title: 'Hidden Secrets',
      backgroundAsset: 'assets/images/backgrounds/ch5_morning_light.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.dust,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.flashback,
      isSecretScene: true,
      memoryTitle: 'The Small Unnoticed Love Yous',
      lines: [
        DialogueLine(
          text:
              'Before it was ever official, love was already living inside their tiniest habits — the way they checked on each other, the secrets nobody else knew, the quiet care that needed no announcement.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'from_secret_to_date',
          text: 'Step into their March date',
          nextSceneId: 'chai_tapri_date',
        ),
      ],
    ),

    'chai_tapri_date': StoryScene(
      id: 'chai_tapri_date',
      chapterLabel: 'CHAPTER 06 · THE DATE',
      title: 'Their Normal Chai Tapri',
      backgroundAsset: 'assets/images/backgrounds/ch6_chai_tapri.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.calm,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowPanRight,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'She did not pick some fancy restaurant. She fixed their date at their normal chai tapri — the exact ordinary spot where they used to meet.',
        ),
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text:
              'This place already holds so many of our talks. Today, I am finally going to say what I feel.',
        ),
        DialogueLine(
          text:
              'Sitting there together with warm chai between them, she was the one who spoke first.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'listen_to_her',
          text: 'Hear what she said first',
          nextSceneId: 'she_spoke_first',
        ),
      ],
    ),

    'she_spoke_first': StoryScene(
      id: 'she_spoke_first',
      chapterLabel: 'CHAPTER 06 · HER WORDS',
      title: 'She Asked First',
      backgroundAsset: 'assets/images/backgrounds/ch6_chai_tapri.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.surprised,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'She looked at him, gathered her courage, and said it plainly:',
        ),
        DialogueLine(
          speaker: 'Her',
          text: 'I have feelings for you.',
        ),
        DialogueLine(
          text:
              'For a second, the noise around the chai tapri seemed to soften — and then he looked back at her with a question of his own.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'hear_his_question',
          text: 'Hear what he asked her',
          nextSceneId: 'do_you_love_me',
        ),
      ],
    ),

    'do_you_love_me': StoryScene(
      id: 'do_you_love_me',
      chapterLabel: 'CHAPTER 06 · THE QUESTION',
      title: 'Do You Love Me?',
      backgroundAsset: 'assets/images/backgrounds/ch6_chai_tapri.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.thoughtful,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          speaker: 'Him',
          text: 'Feelings can be had for anyone... but do you love me?',
        ),
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text: 'No more hiding behind half-words. Just the truth.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'answer_yes',
          text: 'Say "Yes, I love you"',
          nextSceneId: 'yes_i_love_you',
        ),
      ],
    ),

    'yes_i_love_you': StoryScene(
      id: 'yes_i_love_you',
      chapterLabel: 'CHAPTER 06 · THE CONFESSION',
      title: 'Yes, I Love You',
      backgroundAsset: 'assets/images/backgrounds/ch6_chai_tapri.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          speaker: 'Her',
          text: 'Yes, I love you.',
        ),
        DialogueLine(
          speaker: 'Him',
          text: 'I love you too.',
        ),
        DialogueLine(
          text:
              'And right there at their ordinary chai tapri, both of them were completely blushing.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'secret_blush',
          text: 'Stay in that blushing moment at the chai tapri',
          nextSceneId: 'secret_chai_tapri_blush',
          isSecret: true,
          unlocksMemoryId: 'ch6_chai_tapri_blush',
        ),
        StoryChoice(
          id: 'into_new_life',
          text: 'See what began from that moment',
          nextSceneId: 'another_life_begins',
        ),
      ],
    ),

    'secret_chai_tapri_blush': StoryScene(
      id: 'secret_chai_tapri_blush',
      chapterLabel: 'HIDDEN MEMORY · AT THE CHAI TAPRI',
      title: 'Two Blushing Hearts',
      backgroundAsset: 'assets/images/backgrounds/ch6_chai_tapri.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'Blushing Over Chai',
      lines: [
        DialogueLine(
          text:
              'You do not need candles or grand stages for a moment to become unforgettable. Sometimes, a simple cup of chai and the right person saying "Yes, I love you" is everything.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'from_blush_to_new_life',
          text: 'Continue',
          nextSceneId: 'another_life_begins',
        ),
      ],
    ),

    'another_life_begins': StoryScene(
      id: 'another_life_begins',
      chapterLabel: 'CHAPTER 06 · A NEW LIFE',
      title: 'Another Life Started',
      backgroundAsset: 'assets/images/backgrounds/ch5_beach_night.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'From that day at the chai tapri, another life began for both of them — together.',
        ),
        DialogueLine(
          text:
              'Two people stepping into something real, holding each other close, not knowing what would happen in the end — only knowing they were finally each other’s.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'finish_ch6',
          text: 'Close Chapter Six',
          nextSceneId: 'chapter_six_end',
        ),
      ],
    ),

    'chapter_six_end': StoryScene(
      id: 'chapter_six_end',
      chapterLabel: 'CHAPTER 06 · COMPLETE',
      title: 'The Day Everything Changed',
      backgroundAsset: 'assets/images/backgrounds/ch5_beach_night.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'A date at their normal chai tapri. Her courage to speak first. His question that asked for the whole truth. "Yes, I love you."',
        ),
        DialogueLine(
          text:
              'In March, another life began — and their real journey as "us" was only just starting.',
        ),
      ],
    ),
  };
}
