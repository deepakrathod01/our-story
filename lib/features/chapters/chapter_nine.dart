import '../../features/story/story_choice.dart';
import '../../features/story/story_scene.dart';
import 'chapter_model.dart';

class ChapterNine {
  static const String startSceneId = 'sleepless_night_bike';

  static final ChapterModel chapter = ChapterModel(
    id: 'chapter_9',
    number: 9,
    title: 'The Morning Ride, Silence & Ego',
    subtitle: 'THE STORM · PART I',
    monthLabel: 'THE STORM',
    startSceneId: startSceneId,
    scenes: scenes,
    isUnlockedByDefault: true,
    coverAsset: 'assets/images/backgrounds/ch9_sleepless_bike_ride.jpg',
  );

  static const Map<String, StoryScene> scenes = {
    'sleepless_night_bike': StoryScene(
      id: 'sleepless_night_bike',
      chapterLabel: 'CHAPTER 09 · A SLEEPLESS NIGHT',
      title: 'Awake Till Morning',
      backgroundAsset: 'assets/images/backgrounds/ch9_sleepless_bike_ride.jpg',
      presence: CharacterPresence.him,
      expression: CharacterExpression.thoughtful,
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'He made a mistake — and spent the entire night alone, awake and overthinking.',
        ),
        DialogueLine(
          text:
              'When morning finally approached, he could not stay inside anymore. He went outside, took out his bike, and started riding toward the beach.',
        ),
        DialogueLine(
          text:
              'She had no idea he was heading there.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'ride_on',
          text: 'Follow the morning ride',
          nextSceneId: 'old_friend_on_road',
        ),
      ],
    ),

    'old_friend_on_road': StoryScene(
      id: 'old_friend_on_road',
      chapterLabel: 'CHAPTER 09 · ON THE ROAD',
      title: 'An Unplanned Detour',
      backgroundAsset: 'assets/images/backgrounds/ch9_sleepless_bike_ride.jpg',
      presence: CharacterPresence.him,
      expression: CharacterExpression.calm,
      atmosphere: AtmosphereType.dust,
      cameraMotion: CameraMotion.slowPanRight,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'Along the road, he ran into a girl who was an old friend. She asked if she could come along.',
        ),
        DialogueLine(
          speaker: 'Him',
          text: 'Okay, let’s go.',
        ),
        DialogueLine(
          text:
              'They went to the beach together in the morning. In that moment, it just felt like a casual ride — he had no idea how much that morning was about to take from his life.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'story_posted',
          text: 'See what happened when the Instagram story went up',
          nextSceneId: 'insta_story_clash',
        ),
      ],
    ),

    'insta_story_clash': StoryScene(
      id: 'insta_story_clash',
      chapterLabel: 'CHAPTER 09 · THE STORY',
      title: 'You Are Overreacting',
      backgroundAsset: 'assets/images/backgrounds/ch1_phone_night.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.surprised,
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.phoneNotification,
      lines: [
        DialogueLine(
          text:
              'She saw his Instagram story with the other girl — and naturally asked him why he was with her.',
        ),
        DialogueLine(
          text:
              'Exhausted from staying up all night, instead of calming her heart, he cut her off.',
        ),
        DialogueLine(
          speaker: 'Him',
          text: 'She’s just a friend. You are overreacting.',
        ),
        DialogueLine(
          text:
              'And then, too sleepy to keep his eyes open, he went straight to sleep — not realizing how deeply he had just hurt her.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'secret_her_pain',
          text: 'See how deeply those words hurt her',
          nextSceneId: 'secret_her_hurt',
          isSecret: true,
          unlocksMemoryId: 'ch9_her_hurt',
        ),
        StoryChoice(
          id: 'she_goes_offline',
          text: 'See what she did next',
          nextSceneId: 'went_offline',
        ),
      ],
    ),

    'secret_her_hurt': StoryScene(
      id: 'secret_her_hurt',
      chapterLabel: 'HIDDEN MEMORY · HER SILENCE',
      title: 'What Hurt the Most',
      backgroundAsset: 'assets/images/backgrounds/ch2_december_silence.jpg',
      presence: CharacterPresence.her,
      expression: CharacterExpression.thoughtful,
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'Dismissed as Overreacting',
      lines: [
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text:
              'It was not even just the story. It was being brushed off like my feelings did not matter — and then watching him go to sleep while my chest hurt.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'from_hurt_to_offline',
          text: 'Continue',
          nextSceneId: 'went_offline',
        ),
      ],
    ),

    'went_offline': StoryScene(
      id: 'went_offline',
      chapterLabel: 'CHAPTER 09 · OFFLINE',
      title: 'No Replies',
      backgroundAsset: 'assets/images/backgrounds/ch2_december_silence.jpg',
      presence: CharacterPresence.her,
      expression: CharacterExpression.thoughtful,
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.slowPanLeft,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'She talked to her friend about what happened, feeling completely sick at heart.',
        ),
        DialogueLine(
          text:
              'Then she went offline — and stopped replying to him altogether.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'he_wakes_up',
          text: 'See what happened when he woke up',
          nextSceneId: 'waking_up_scared',
        ),
      ],
    ),

    'waking_up_scared': StoryScene(
      id: 'waking_up_scared',
      chapterLabel: 'CHAPTER 09 · THE WORST MOMENT',
      title: 'Running to Find Her',
      backgroundAsset: 'assets/images/backgrounds/ch9_running_to_find_her.jpg',
      presence: CharacterPresence.him,
      expression: CharacterExpression.surprised,
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.shake,
      lines: [
        DialogueLine(
          text:
              'When he woke up to her silence, fear hit him harder than anything ever had.',
        ),
        DialogueLine(
          speaker: 'Him',
          isThought: true,
          text: 'Is this going to end? Did I just ruin everything between us?',
        ),
        DialogueLine(
          text:
              'It was the worst moment. He rushed out of the house and ran to find her.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'secret_panic',
          text: 'Feel the panic of almost losing her',
          nextSceneId: 'secret_waking_up_scared',
          isSecret: true,
          unlocksMemoryId: 'ch9_waking_up_scared',
        ),
        StoryChoice(
          id: 'to_ch9_end',
          text: 'Check his phone as she finally texts',
          nextSceneId: 'chapter_nine_end',
        ),
      ],
    ),

    'secret_waking_up_scared': StoryScene(
      id: 'secret_waking_up_scared',
      chapterLabel: 'HIDDEN MEMORY · FEAR OF LOSING HER',
      title: 'Never Again',
      backgroundAsset: 'assets/images/backgrounds/ch9_running_to_find_her.jpg',
      presence: CharacterPresence.him,
      expression: CharacterExpression.thoughtful,
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'Running to Find Her',
      lines: [
        DialogueLine(
          text:
              'Sometimes it takes the terrifying silence of almost losing someone to realize how carelessly a single moment can break a heart.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'from_panic_to_end',
          text: 'Continue',
          nextSceneId: 'chapter_nine_end',
        ),
      ],
    ),

    'chapter_nine_end': StoryScene(
      id: 'chapter_nine_end',
      chapterLabel: 'CHAPTER 09 · TO BE CONTINUED',
      title: 'Angry & Full of Ego',
      backgroundAsset: 'assets/images/backgrounds/ch9_running_to_find_her.jpg',
      presence: CharacterPresence.both,
      expression: CharacterExpression.thoughtful,
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.phoneNotification,
      lines: [
        DialogueLine(
          text:
              'Finally, she texted him — and they decided to meet.',
        ),
        DialogueLine(
          text:
              'Both of them were angry. Both of them were carrying a lot of ego.',
        ),
        DialogueLine(
          text:
              'To be continued...',
        ),
      ],
    ),
  };
}
