import '../../features/story/story_choice.dart';
import '../../features/story/story_scene.dart';
import 'chapter_model.dart';

class ChapterEleven {
  static const String startSceneId = 'restaurant_first_kiss';

  static final ChapterModel chapter = ChapterModel(
    id: 'chapter_11',
    number: 11,
    title: 'The First Kiss & Midnight Rickshaw',
    subtitle: 'FIRST KISS · UNFORGETTABLE EVENING',
    monthLabel: 'THE FIRST KISS',
    startSceneId: startSceneId,
    scenes: scenes,
    isUnlockedByDefault: true,
    coverAsset: 'assets/images/backgrounds/ch11_first_kiss_beach.jpg',
  );

  static const Map<String, StoryScene> scenes = {
    'restaurant_first_kiss': StoryScene(
      id: 'restaurant_first_kiss',
      chapterLabel: 'CHAPTER 11 · THE FIRST KISS',
      title: 'Shy & Cute',
      backgroundAsset: 'assets/images/backgrounds/ch8_beachside_restaurant.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'One evening, they went back to the beach and sat drinking together at the beachside restaurant.',
        ),
        DialogueLine(
          text:
              'The air felt warm, close, and electric. Slowly, they leaned in — trying to kiss — and then, they actually did.',
        ),
        DialogueLine(
          text:
              'Their very first kiss, right there in the restaurant. Both of them were so shy and cute afterward, hardly knowing where to look.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'secret_shy_smile',
          text: 'Stay in that shy, blushing moment right after',
          nextSceneId: 'secret_first_kiss_shyness',
          isSecret: true,
          unlocksMemoryId: 'ch11_first_kiss_shyness',
        ),
        StoryChoice(
          id: 'walk_to_beach_night',
          text: 'Step out onto the beach as night falls',
          nextSceneId: 'beach_night_kisses',
        ),
      ],
    ),

    'secret_first_kiss_shyness': StoryScene(
      id: 'secret_first_kiss_shyness',
      chapterLabel: 'HIDDEN MEMORY · FIRST KISS',
      title: 'Heartbeats Over the Ocean',
      backgroundAsset: 'assets/images/backgrounds/ch8_beachside_restaurant.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.surprised,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'Their Very First Kiss',
      lines: [
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text: 'Did that really just happen? My heart is beating so fast.',
        ),
        DialogueLine(
          speaker: 'Him',
          isThought: true,
          text: 'She looks so cute when she gets shy like that.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'from_shy_to_beach',
          text: 'Walk down to the beach',
          nextSceneId: 'beach_night_kisses',
        ),
      ],
    ),

    'beach_night_kisses': StoryScene(
      id: 'beach_night_kisses',
      chapterLabel: 'CHAPTER 11 · ON THE SAND',
      title: 'Under the Night Sky',
      backgroundAsset: 'assets/images/backgrounds/ch11_first_kiss_beach.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.slowPanRight,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'They walked out onto the sand to sit by the water. When night settled in around them, all the shyness melted into closeness.',
        ),
        DialogueLine(
          text:
              'Listening to the dark waves roll onto the shore, they kissed a lot — unhurried and completely lost in each other.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'head_home_rickshaw',
          text: 'Take an autorickshaw back home',
          nextSceneId: 'autorickshaw_home',
        ),
      ],
    ),

    'autorickshaw_home': StoryScene(
      id: 'autorickshaw_home',
      chapterLabel: 'CHAPTER 11 · THE RIDE HOME',
      title: 'In the Autorickshaw',
      backgroundAsset: 'assets/images/backgrounds/ch11_autorickshaw_night.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.dust,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'Even when it was time to head home in the autorickshaw, neither of them wanted the night to pause.',
        ),
        DialogueLine(
          text:
              'Sitting close in the back as streetlights drifted past, they kept kissing each other — and somehow it felt even sweeter.',
        ),
        DialogueLine(
          text:
              'Neither of them hesitated for a second, as if this was the only thing they had ever wanted.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'secret_rickshaw',
          text: 'Remember how effortless that rickshaw ride felt',
          nextSceneId: 'secret_rickshaw_ride',
          isSecret: true,
          unlocksMemoryId: 'ch11_rickshaw_ride',
        ),
        StoryChoice(
          id: 'get_home_and_talk',
          text: 'Reach home and keep talking',
          nextSceneId: 'late_night_recap',
        ),
      ],
    ),

    'secret_rickshaw_ride': StoryScene(
      id: 'secret_rickshaw_ride',
      chapterLabel: 'HIDDEN MEMORY · CITY LIGHTS',
      title: 'No Hesitation',
      backgroundAsset: 'assets/images/backgrounds/ch11_autorickshaw_night.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'Kisses in the Autorickshaw',
      lines: [
        DialogueLine(
          text:
              'Golden streetlamps blurred past the open sides of the autorickshaw while two people who had survived so much pain finally felt completely free.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'from_rickshaw_to_home',
          text: 'Head home',
          nextSceneId: 'late_night_recap',
        ),
      ],
    ),

    'late_night_recap': StoryScene(
      id: 'late_night_recap',
      chapterLabel: 'CHAPTER 11 · AFTERWARDS',
      title: 'Talking About Every Kiss',
      backgroundAsset: 'assets/images/backgrounds/ch3_whatsapp_calls.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowPanLeft,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'When they finally reached their homes, they still could not stop smiling — talking a lot about the kisses before finally resting and falling asleep.',
        ),
        DialogueLine(
          text:
              'And from the very next day onward, every time they went back to the beach, they kissed a lot there too.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'finish_ch11',
          text: 'Close Chapter Eleven',
          nextSceneId: 'chapter_eleven_end',
        ),
      ],
    ),

    'chapter_eleven_end': StoryScene(
      id: 'chapter_eleven_end',
      chapterLabel: 'CHAPTER 11 · COMPLETE',
      title: 'A New Favorite Habit',
      backgroundAsset: 'assets/images/backgrounds/ch11_first_kiss_beach.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.happy,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'A shy first kiss at the restaurant. Nighttime kisses by the ocean. An unforgettable autorickshaw ride home with zero hesitation.',
        ),
        DialogueLine(
          text:
              'And from that night on, the beach was never quite the same again.',
        ),
      ],
    ),
  };
}
