import '../story/story_scene.dart';

class ChapterModel {
  final String id;
  final int number;
  final String title;
  final String subtitle;
  final String monthLabel;
  final String startSceneId;
  final Map<String, StoryScene> scenes;
  final bool isUnlockedByDefault;
  final String? coverAsset;

  const ChapterModel({
    required this.id,
    required this.number,
    required this.title,
    required this.subtitle,
    required this.monthLabel,
    required this.startSceneId,
    required this.scenes,
    this.isUnlockedByDefault = false,
    this.coverAsset,
  });

  String get formattedNumber => number.toString().padLeft(2, '0');
}
