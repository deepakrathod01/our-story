import '../../features/story/story_choice.dart';
import '../../features/story/story_scene.dart';
import 'chapter_model.dart';

class ChapterTwo {
  static const String startSceneId = 'talking_all_day';

  static final ChapterModel chapter = ChapterModel(
    id: 'chapter_2',
    number: 2,
    title: '21, 24 & The December Silence',
    subtitle: 'GROWING CLOSER · NOV – DEC 2025',
    monthLabel: 'NOVEMBER – DECEMBER 2025',
    startSceneId: startSceneId,
    scenes: scenes,
    isUnlockedByDefault: true,
    coverAsset: 'assets/images/backgrounds/ch2_talking_evening.jpg',
  );

  static const Map<String, StoryScene> scenes = {
    'talking_all_day': StoryScene(
      id: 'talking_all_day',
      chapterLabel: 'CHAPTER 02 · THE NEXT DAY',
      title: 'Hours Without Noticing',
      backgroundAsset: 'assets/images/backgrounds/ch2_talking_evening.jpg',
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'What started as one awkward reply the day before turned into something completely unexpected the next day.',
        ),
        DialogueLine(
          text:
              'They talked. And kept talking. One topic rolled into another until hours had slipped by without her even realizing it.',
        ),
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text: 'Okay... talking to him is actually really easy.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'exchange_ig',
          text: 'Move the conversation over to Instagram',
          nextSceneId: 'instagram_exchange',
        ),
      ],
    ),

    'instagram_exchange': StoryScene(
      id: 'instagram_exchange',
      chapterLabel: 'CHAPTER 02 · INSTAGRAM',
      title: 'Trading Usernames',
      backgroundAsset: 'assets/images/backgrounds/ch2_talking_evening.jpg',
      atmosphere: AtmosphereType.dust,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.phoneNotification,
      lines: [
        DialogueLine(
          text:
              'Eventually, they asked for each other’s Instagram IDs.',
        ),
        DialogueLine(
          text:
              'Scrolling through a new profile always reveals a little more about the person on the other side of the screen — their world, their friends, their age.',
        ),
        DialogueLine(
          text:
              'And that was when she realized something she had not expected.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'discover_ages',
          text: 'Realize the age difference',
          nextSceneId: 'age_surprise',
        ),
      ],
    ),

    'age_surprise': StoryScene(
      id: 'age_surprise',
      chapterLabel: 'CHAPTER 02 · 21 & 24',
      title: 'Older Than Him',
      backgroundAsset: 'assets/images/backgrounds/ch2_talking_evening.jpg',
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.slowPanLeft,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'It turned out she was older than him. She was 24, and he was 21 at the time.',
        ),
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text: 'Wait... he is 21? And I am 24?',
        ),
        DialogueLine(
          text:
              'It could have been an awkward pause. Instead, they kept talking all day — and as the pieces came together, an even bigger surprise was waiting.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'discover_connection',
          text: 'Keep talking and connect the dots',
          nextSceneId: 'sisters_friend',
        ),
      ],
    ),

    'sisters_friend': StoryScene(
      id: 'sisters_friend',
      chapterLabel: 'CHAPTER 02 · A SMALL WORLD',
      title: 'Her Friend’s Little Brother',
      backgroundAsset: 'assets/images/backgrounds/ch2_childhood_flashback.jpg',
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.flashback,
      lines: [
        DialogueLine(
          text:
              'As they talked more that day, the truth clicked into place.',
        ),
        DialogueLine(
          text:
              'She was his sister’s friend. They used to play together years ago — back when he was just a kid, around eight or ten years old.',
        ),
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text:
              'No way... I used to play with his sister when he was that small? How did we end up talking like this now?',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'remember_past',
          text: 'Let that childhood memory sink in for a moment',
          nextSceneId: 'secret_childhood_memory',
          isSecret: true,
          unlocksMemoryId: 'ch2_childhood_memory',
        ),
        StoryChoice(
          id: 'keep_talking',
          text: 'Laugh at how small the world is and keep talking',
          nextSceneId: 'talking_even_more',
        ),
      ],
    ),

    'secret_childhood_memory': StoryScene(
      id: 'secret_childhood_memory',
      chapterLabel: 'HIDDEN MEMORY · YEARS AGO',
      title: 'Before They Knew',
      backgroundAsset: 'assets/images/backgrounds/ch2_childhood_flashback.jpg',
      atmosphere: AtmosphereType.dust,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.flashback,
      isSecretScene: true,
      memoryTitle: 'A Small World After All',
      lines: [
        DialogueLine(
          text:
              'Years ago, their worlds had already crossed paths — just two completely different stages of growing up, neither of them ever imagining a future conversation like this.',
        ),
        DialogueLine(
          text:
              'Funny how life sometimes keeps people quietly in the background until the exact moment they are meant to meet again.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'back_to_present_chat',
          text: 'Return to their conversation',
          nextSceneId: 'talking_even_more',
        ),
      ],
    ),

    'talking_even_more': StoryScene(
      id: 'talking_even_more',
      chapterLabel: 'CHAPTER 02 · CLOSER',
      title: 'Every Day Since',
      backgroundAsset: 'assets/images/backgrounds/ch2_talking_evening.jpg',
      atmosphere: AtmosphereType.warmGlow,
      cameraMotion: CameraMotion.slowPanRight,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'After that realization, the awkwardness vanished completely. They started talking a lot — day after day, message after message.',
        ),
        DialogueLine(
          text:
              'For someone who had spent six months guarding her heart, having someone she genuinely looked forward to talking to felt warm and unfamiliar.',
        ),
        DialogueLine(
          text:
              'And before she knew it, November slipped into December 2025.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'enter_december',
          text: 'Step into December 2025',
          nextSceneId: 'december_arrives',
        ),
      ],
    ),

    'december_arrives': StoryScene(
      id: 'december_arrives',
      chapterLabel: 'CHAPTER 02 · DECEMBER 2025',
      title: 'When Everything Paused',
      backgroundAsset: 'assets/images/backgrounds/ch2_december_silence.jpg',
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'December 2025 arrived. Everything seemed fine — until suddenly, it wasn’t.',
        ),
        DialogueLine(
          text:
              'After some time, he disappeared.',
        ),
        DialogueLine(
          text:
              'Before stepping away, he told her to wait for him — that he was having issues in his life and could not talk to anyone right now.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'read_message_again',
          text: 'Stare at the screen, trying to process it',
          nextSceneId: 'he_disappears',
        ),
      ],
    ),

    'he_disappears': StoryScene(
      id: 'he_disappears',
      chapterLabel: 'CHAPTER 02 · THE SILENCE',
      title: 'Wait For Me',
      backgroundAsset: 'assets/images/backgrounds/ch2_december_silence.jpg',
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.slowZoomIn,
      transition: SceneTransitionType.phoneNotification,
      lines: [
        DialogueLine(
          text:
              'The chat that had been so full of life suddenly went quiet.',
        ),
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text:
              'What happened? Why did he suddenly pull away from everyone? Did I do something wrong, or is he really going through something?',
        ),
        DialogueLine(
          text:
              'A hundred questions raced through her mind. Yet when it came time to reply, she held everything back.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'send_okay',
          text: 'Send just one word: "okay"',
          nextSceneId: 'one_text_okay',
        ),
        StoryChoice(
          id: 'hesitate_then_okay',
          text: 'Type, erase, and finally send only "okay"',
          nextSceneId: 'one_text_okay',
        ),
      ],
    ),

    'one_text_okay': StoryScene(
      id: 'one_text_okay',
      chapterLabel: 'CHAPTER 02 · ONE TEXT',
      title: 'Just "Okay"',
      backgroundAsset: 'assets/images/backgrounds/ch2_december_silence.jpg',
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.slowPanLeft,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              'She sent only one text: "okay".',
        ),
        DialogueLine(
          text:
              'On the screen, it looked calm. Simple. Understanding.',
        ),
        DialogueLine(
          text:
              'Inside, she was overthinking every single detail of why he had disappeared.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'stay_in_overthinking',
          text: 'Look into what she was really feeling inside',
          nextSceneId: 'secret_overthinking',
          isSecret: true,
          unlocksMemoryId: 'ch2_december_overthinking',
        ),
        StoryChoice(
          id: 'end_chapter_two',
          text: 'Wait in the December silence',
          nextSceneId: 'chapter_two_end',
        ),
      ],
    ),

    'secret_overthinking': StoryScene(
      id: 'secret_overthinking',
      chapterLabel: 'HIDDEN MEMORY · OVERTHINKING',
      title: 'Behind One Word',
      backgroundAsset: 'assets/images/backgrounds/ch2_december_silence.jpg',
      atmosphere: AtmosphereType.rain,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      isSecretScene: true,
      memoryTitle: 'What "Okay" Really Meant',
      lines: [
        DialogueLine(
          speaker: 'Her',
          isThought: true,
          text:
              'I only said okay because I did not want to add to whatever he is dealing with. But I cannot stop thinking about why he left like that.',
        ),
        DialogueLine(
          text:
              'After everything she had already survived that year, waiting without answers was the hardest kind of silence.',
        ),
      ],
      choices: [
        StoryChoice(
          id: 'to_ch2_ending',
          text: 'Continue',
          nextSceneId: 'chapter_two_end',
        ),
      ],
    ),

    'chapter_two_end': StoryScene(
      id: 'chapter_two_end',
      chapterLabel: 'CHAPTER 02 · COMPLETE',
      title: 'Left Waiting',
      backgroundAsset: 'assets/images/backgrounds/ch2_december_silence.jpg',
      atmosphere: AtmosphereType.stars,
      cameraMotion: CameraMotion.gentleFloat,
      transition: SceneTransitionType.fade,
      lines: [
        DialogueLine(
          text:
              '21 and 24. Her friend’s little brother. Endless conversations that made December feel warm — until the silence arrived.',
        ),
        DialogueLine(
          text:
              'One text. "Okay." And a mind full of overthinking, waiting to see if he would ever come back.',
        ),
      ],
    ),
  };
}
