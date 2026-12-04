import '../../features/story/story_choice.dart';
import '../../features/story/story_scene.dart';
import 'chapter_model.dart';

class ChapterEight {
  static const String startSceneId = 'beach_days';

  static final ChapterModel chapter = ChapterModel(
    id: 'chapter_8',
    number: 8,
    title: 'Beach Nights, Drinks & Blooming Love',
    subtitle: 'BLOOMING TOGETHER · MAY',
    monthLabel: 'MAY',
    startSceneId: startSceneId,
    scenes: scenes,
    isUnlockedByDefault: true,
    coverAsset: 'assets/images/backgrounds/ch8_beach_walks.jpg',
  );

  static const Map<String, StoryScene> scenes = {
    'beach_days': StoryScene(
      id: 'beach_days',
      chapterLabel: 'CHAPTER 08 · BY THE OCEAN',
      title: 'Back to the Beach',
      backgroundAsset: 'assets/images/backgrounds/ch8_beach_walks.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'In this chapter, the beach became their favorite place in the world. They went there a lot — like, a lot.',
        ),
        DialogueLine(
          text:
              'Salt air, waves rolling in, and the comfort of having nowhere else they needed to be except right beside each other.',
        ),
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text: 'Every time we come here, everything inside me feels lighter.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'secret_shore_walk',
          text: 'Take a quiet walk along the shoreline together',
          nextSceneId: 'secret_beach_walks',
          isSecret: true,
          unlocksMemoryId: 'ch8_beach_walks',
        ),
        StoryChoice(
          id: 'to_restaurant',
          text: 'Head to the beachside restaurant',
          nextSceneId: 'beachside_restaurant',
        ),
      ],
    ),

    'secret_beach_walks': StoryScene(
      id: 'secret_beach_walks',
      chapterLabel: 'HIDDEN MEMORY · SHORELINE',
      title: 'Footprints by the Waves',
      backgroundAsset: 'assets/images/backgrounds/ch8_beach_walks.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'Countless Beach Trips',
      lines: [
        DialogueLine(
          text:
              'Months earlier, he had screamed to the waves that he wanted to marry her. Now, they were walking those same shores side by side — calm, happy, and unhurried.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'from_walk_to_restaurant',
          text: 'Sit down at the beachside restaurant',
          nextSceneId: 'beachside_restaurant',
        ),
      ],
    ),

    'beachside_restaurant': StoryScene(
      id: 'beachside_restaurant',
      chapterLabel: 'CHAPTER 08 · BEACHSIDE',
      title: 'Drinks by the Sea',
      backgroundAsset: 'assets/images/backgrounds/ch8_beachside_restaurant.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowPanRight,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'They used to drink together at a beachside restaurant, listening to the ocean in the background while warm lights glowed around their table.',
        ),
        DialogueLine(
          text:
              'And in that relaxed, open space, something beautiful happened — they started expressing everything.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'listen_to_talks',
          text: 'Listen to what they talked about',
          nextSceneId: 'expressing_everything',
        ),
      ],
    ),

    'expressing_everything': StoryScene(
      id: 'expressing_everything',
      chapterLabel: 'CHAPTER 08 · OPEN HEARTS',
      title: 'Talking About Everything',
      backgroundAsset: 'assets/images/backgrounds/ch8_beachside_restaurant.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'They talked about everything — their feelings, their dreams, the little things that made them laugh, and the thoughts they used to keep hidden.',
        ),
        DialogueLine(
          speaker: 'Him',
          isThought: true,
          text:
              'The more we talk like this, the closer she feels. There is nothing I have to hide around her.',
        ),
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text: 'It feels so easy to just be myself with him.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'see_how_things_changed',
          text: 'See how their bond grew stronger',
          nextSceneId: 'less_fighting_more_love',
        ),
      ],
    ),

    'less_fighting_more_love': StoryScene(
      id: 'less_fighting_more_love',
      chapterLabel: 'CHAPTER 08 · BLOOMING',
      title: 'Cute, New & Blooming',
      backgroundAsset: 'assets/images/backgrounds/ch8_beach_walks.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.dust,
      cameraMotion: CameraMotion.slowPanLeft,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'They started fighting less and less.',
        ),
        DialogueLine(
          text:
              'Everything between them felt so beautiful and new — cute, gentle, and blooming right in front of their eyes.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'secret_bloom',
          text: 'Pause and admire how far they had come',
          nextSceneId: 'secret_blooming_love',
          isSecret: true,
          unlocksMemoryId: 'ch8_blooming_love',
        ),
        StoryChoice(
          id: 'finish_ch8',
          text: 'Close Chapter Eight',
          nextSceneId: 'chapter_eight_end',
        ),
      ],
    ),

    'secret_blooming_love': StoryScene(
      id: 'secret_blooming_love',
      chapterLabel: 'HIDDEN MEMORY · IN FULL BLOOM',
      title: 'Softest Season',
      backgroundAsset: 'assets/images/backgrounds/ch8_beach_walks.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'Cute & Blooming',
      lines: [
        DialogueLine(
          text:
              'After months of hurt, silence, confusion, and learning, love finally stopped feeling heavy — and started feeling like spring.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'to_ch8_end',
          text: 'Continue',
          nextSceneId: 'chapter_eight_end',
        ),
      ],
    ),

    'chapter_eight_end': StoryScene(
      id: 'chapter_eight_end',
      chapterLabel: 'CHAPTER 08 · COMPLETE',
      title: 'Everything Was Beautiful',
      backgroundAsset: 'assets/images/backgrounds/ch8_beach_walks.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'Countless beach trips. Drinks by the sea. Honest conversations where nothing was held back. Fewer fights, and a love that felt cute, new, and blooming.',
        ),
        DialogueLine(
          text:
              'And their story still had more chapters waiting.',
        ),
      ],
    ),
  };
}
