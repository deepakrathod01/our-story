class StoryChoice {
  final String id;
  final String text;
  final String nextSceneId;
  final String? unlocksMemoryId;
  final bool isSecret;

  const StoryChoice({
    required this.id,
    required this.text,
    required this.nextSceneId,
    this.unlocksMemoryId,
    this.isSecret = false,
  });
}
