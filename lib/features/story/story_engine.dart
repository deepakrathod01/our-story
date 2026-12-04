import 'story_scene.dart';
import 'story_choice.dart';

class StoryEngine {
  final Map<String, StoryScene> scenes;
  final List<String> history = [];

  late StoryScene currentScene;

  StoryEngine({required this.scenes, required String startSceneId}) {
    currentScene = scenes[startSceneId]!;
    history.add(startSceneId);
  }

  void choose(StoryChoice choice) {
    final nextScene = scenes[choice.nextSceneId];

    if (nextScene == null) {
      throw StateError('Scene not found: ${choice.nextSceneId}');
    }

    currentScene = nextScene;
    history.add(nextScene.id);
  }

  bool get isEnding => currentScene.isEnding;

  void restart(String startSceneId) {
    currentScene = scenes[startSceneId]!;
    history.clear();
    history.add(startSceneId);
  }
}
