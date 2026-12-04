import '../../features/story/story_choice.dart';
import '../../features/story/story_scene.dart';
import 'chapter_model.dart';

class ChapterOne {
  static const String startSceneId = 'quiet_aftermath';

  static final ChapterModel chapter = ChapterModel(
    id: 'chapter_1',
    number: 1,
    title: 'The Cat, The Traffic & The First Hello',
    subtitle: 'THE BEGINNING · NOVEMBER 2025',
    monthLabel: 'NOVEMBER 2025',
    startSceneId: startSceneId,
    scenes: scenes,
    isUnlockedByDefault: true,
    coverAsset: 'assets/images/backgrounds/ch1_rainy_bedroom.jpg',
  );

  static const Map<String, StoryScene> scenes = {
    'quiet_aftermath': StoryScene(
      id: 'quiet_aftermath',
      chapterLabel: 'CHAPTER 01 · NOVEMBER 2025',
      title: 'Before Everything Changed',
      backgroundAsset: 'assets/images/backgrounds/ch1_rainy_bedroom.jpg',
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'Before this story ever had two names in it, there was a whole chapter that belonged only to her.',
        ),
        DialogueLine(
          text:
              'A quiet room. Rain tapping softly against the windowpane. And memories she never asked to carry.',
        ),
        DialogueLine(
          text:
              'Someone she had trusted had done her wrong — had cheated on her, leaving behind a kind of hurt that does not fade overnight.',
        ),
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text: 'Why does it still feel so heavy, even when the room is silent?',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'look_back',
          text: 'Remember how hard those days felt',
          nextSceneId: 'the_betrayal',
        ),
        StoryChoice(
          id: 'move_forward',
          text: 'Follow her through the months that followed',
          nextSceneId: 'six_months_rain',
        ),
      ],
    ),

    'the_betrayal': StoryScene(
      id: 'the_betrayal',
      chapterLabel: 'CHAPTER 01 · FLASHBACK',
      title: 'The Hurt Nobody Saw',
      backgroundAsset: 'assets/images/backgrounds/ch1_rainy_bedroom.jpg',
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.slowPanLeft,
      transition: SceneTransitionType.flashback,
      lines: [
        DialogueLine(
          text:
              'Betrayal changes the way a quiet evening feels. It makes you replay moments, question trust, and guard your heart a little tighter.',
        ),
        DialogueLine(
          text:
              'She did not make a loud spectacle of her pain. Most days, she simply carried it quietly on her own.',
        ),
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text: 'I just need time. Even if I do not know how long it will take.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'into_six_months',
          text: 'Step into the six months that followed',
          nextSceneId: 'six_months_rain',
        ),
      ],
    ),

    'six_months_rain': StoryScene(
      id: 'six_months_rain',
      chapterLabel: 'CHAPTER 01 · SIX MONTHS',
      title: 'Six Months',
      backgroundAsset: 'assets/images/backgrounds/ch1_rainy_bedroom.jpg',
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'For six long months, depression sat quietly beside her. Days blurred together — some manageable, others much heavier than they looked from the outside.',
        ),
        DialogueLine(
          text:
              'There was no sudden miracle. Just her, waking up each morning and choosing to keep going anyway.',
        ),
        DialogueLine(
          text:
              'And slowly, almost without realizing it, she began making room for herself again.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'window_promise',
          text: 'Pause by the window for a quiet moment',
          nextSceneId: 'secret_window_promise',
          isSecret: true,
          unlocksMemoryId: 'ch1_window_promise',
        ),
        StoryChoice(
          id: 'start_gym',
          text: 'Start building a new routine',
          nextSceneId: 'gym_routine',
        ),
      ],
    ),

    'secret_window_promise': StoryScene(
      id: 'secret_window_promise',
      chapterLabel: 'HIDDEN MEMORY · HER STRENGTH',
      title: 'A Quiet Promise',
      backgroundAsset: 'assets/images/backgrounds/ch1_rainy_bedroom.jpg',
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'A Quiet Promise to Herself',
      lines: [
        DialogueLine(
          text:
              'Through the break in the clouds, a few faint stars appeared over the city.',
        ),
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text:
              'I survived six months I never thought I would get through. From here on, I am doing things for me.',
        ),
        DialogueLine(
          text:
              'It was a small, unspoken promise — and the turning point of everything.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'to_gym',
          text: 'Take that first step',
          nextSceneId: 'gym_routine',
        ),
      ],
    ),

    'gym_routine': StoryScene(
      id: 'gym_routine',
      chapterLabel: 'CHAPTER 01 · A NEW ROUTINE',
      title: 'Finding Her Rhythm',
      backgroundAsset: 'assets/images/backgrounds/ch1_gym_evening.jpg',
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowPanRight,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'She started going to the gym.',
        ),
        DialogueLine(
          text:
              'Warm evening lights, steady music, a routine that belonged entirely to her. A reason to show up, breathe, and feel strong in her own skin again.',
        ),
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text: 'It feels good to finally focus on myself again.',
        ),
        DialogueLine(
          text:
              'By the time six months had passed, life was gently opening a new window. And around her, everyone seemed to be talking about one app.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'to_snapchat',
          text: 'See what everyone was using',
          nextSceneId: 'snapchat_trend',
        ),
      ],
    ),

    'snapchat_trend': StoryScene(
      id: 'snapchat_trend',
      chapterLabel: 'CHAPTER 01 · NOVEMBER 2025',
      title: 'Everyone Was on Snapchat',
      backgroundAsset: 'assets/images/backgrounds/ch1_gym_evening.jpg',
      atmosphere: AtmosphereType.dust,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'It was November 2025. Everybody around her was using Snapchat — sending random snaps and sharing little pieces of their day.',
        ),
        DialogueLine(
          text:
              'So she decided to download it too. No expectations. No grand plan. Just another app on her phone.',
        ),
        DialogueLine(
          text:
              'And then came one completely ordinary day.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'to_cat',
          text: 'Open Snapchat on that ordinary day',
          nextSceneId: 'cat_video',
        ),
      ],
    ),

    'cat_video': StoryScene(
      id: 'cat_video',
      chapterLabel: 'CHAPTER 01 · THE RANDOM DAY',
      title: 'Just a Cat Video',
      backgroundAsset: 'assets/images/backgrounds/ch1_cat_moment.jpg',
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'One random day, she spotted a cute cat and recorded a quick video, posting it on Snapchat.',
        ),
        DialogueLine(
          text:
              'To her, it was nothing more than a passing, everyday moment.',
        ),
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text: 'Cute. Let me just post this and get on with my day.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'post_directly',
          text: 'Post the video and put the phone down',
          nextSceneId: 'traffic_notification',
        ),
        StoryChoice(
          id: 'watch_cat_again',
          text: 'Replay the cat video once with a small smile',
          nextSceneId: 'secret_cat_smile',
          isSecret: true,
          unlocksMemoryId: 'ch1_cat_moment',
        ),
      ],
    ),

    'secret_cat_smile': StoryScene(
      id: 'secret_cat_smile',
      chapterLabel: 'HIDDEN MEMORY · THE SPARK',
      title: 'An Unplanned Smile',
      backgroundAsset: 'assets/images/backgrounds/ch1_cat_moment.jpg',
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'Before the First Notification',
      lines: [
        DialogueLine(
          text:
              'She watched the clip one more time and smiled to herself — a light, effortless smile that would have surprised the version of her from six months ago.',
        ),
        DialogueLine(
          text:
              'She had no idea that this tiny video was about to become the first page of something unforgettable.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'post_after_smile',
          text: 'Post the story',
          nextSceneId: 'traffic_notification',
        ),
      ],
    ),

    'traffic_notification': StoryScene(
      id: 'traffic_notification',
      chapterLabel: 'CHAPTER 01 · THE NOTIFICATION',
      title: 'The Loud Traffic',
      backgroundAsset: 'assets/images/backgrounds/ch1_phone_night.jpg',
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.phoneNotification,
      lines: [
        DialogueLine(
          text:
              'Later, her phone screen lit up in the dim room. A Snapchat notification.',
        ),
        DialogueLine(
          text:
              'A guy had sent her a request — and texted her about her cat video, saying how loud the traffic was because he did not have his earphones on.',
        ),
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text:
              'Wait... out of everything in that video, he noticed the traffic noise? That is kind of random.',
        ),
        DialogueLine(
          text:
              'What she did not know at all was that he was already a little bit into her.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'reply_once',
          text: 'Send a brief reply — just once',
          nextSceneId: 'one_reply',
        ),
        StoryChoice(
          id: 'reply_awkward',
          text: 'Feel a little awkward and keep it very short',
          nextSceneId: 'one_reply_hesitant',
        ),
      ],
    ),

    'one_reply': StoryScene(
      id: 'one_reply',
      chapterLabel: 'CHAPTER 01 · ONE REPLY',
      title: 'Just Once That Day',
      backgroundAsset: 'assets/images/backgrounds/ch1_phone_night.jpg',
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.slowPanLeft,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'She replied once that day — and left it at that.',
        ),
        DialogueLine(
          text:
              'No long late-night chat. No sudden sparks flying across the screen. Just a single reply, and the day quietly came to an end.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'to_next_day',
          text: 'Wait until tomorrow',
          nextSceneId: 'the_next_day',
        ),
      ],
    ),

    'one_reply_hesitant': StoryScene(
      id: 'one_reply_hesitant',
      chapterLabel: 'CHAPTER 01 · A LITTLE AWKWARD',
      title: 'She Had No Idea',
      backgroundAsset: 'assets/images/backgrounds/ch1_phone_night.jpg',
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.slowPanLeft,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'To her, it felt a little awkward at first. She did not really respond much — just one brief reply that day.',
        ),
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text: 'Just another random Snapchat message. Nothing more.',
        ),
        DialogueLine(
          text:
              'She had completely no idea that on the other side of that request, someone was quietly hoping she would reply again.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'to_next_day_from_awkward',
          text: 'See what happened the next day',
          nextSceneId: 'the_next_day',
        ),
      ],
    ),

    'the_next_day': StoryScene(
      id: 'the_next_day',
      chapterLabel: 'CHAPTER 01 · THE NEXT DAY',
      title: 'When They Actually Talked',
      backgroundAsset: 'assets/images/backgrounds/ch1_phone_night.jpg',
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'It did not happen on the day of the cat video.',
        ),
        DialogueLine(
          text:
              'It happened the next day.',
        ),
        DialogueLine(
          text:
              'One message led to another, and for the first time, they actually started talking. Still a little awkward from her side, still completely unaware of how he felt — yet something gentle had begun.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'finish_chapter_one',
          text: 'Close Chapter One',
          nextSceneId: 'chapter_complete',
        ),
      ],
    ),

    'chapter_complete': StoryScene(
      id: 'chapter_complete',
      chapterLabel: 'CHAPTER 01 · COMPLETE',
      title: 'November 2025',
      backgroundAsset: 'assets/images/backgrounds/ch1_phone_night.jpg',
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'Six months of healing. A gym routine. A newly downloaded app. One cat video. Loud traffic without earphones. One reply. And a real conversation the very next day.',
        ),
        DialogueLine(
          text:
              'She walked into November 2025 simply trying to feel okay again — never knowing that her story was about to intertwine with someone who would cherish every chapter to come.',
        ),
      ],
    ),
  };
}
