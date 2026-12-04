import 'package:hive_ce_flutter/hive_flutter.dart';

class ProgressService {
  static const String _boxName = 'our_story_progress';
  static const String _completedChaptersKey = 'completed_chapters';
  static const String _unlockedMemoriesKey = 'unlocked_memories';
  static const String _lastChapterIdKey = 'last_chapter_id';
  static const String _lastSceneIdKey = 'last_scene_id';

  static Box<dynamic>? _box;

  static Future<void> init() async {
    await Hive.initFlutter();
    _box = await Hive.openBox<dynamic>(_boxName);
  }

  static Set<String> get completedChapterIds {
    final list = _box?.get(_completedChaptersKey) as List<dynamic>?;
    return list?.map((e) => e.toString()).toSet() ?? <String>{};
  }

  static Set<String> get unlockedMemoryIds {
    final list = _box?.get(_unlockedMemoriesKey) as List<dynamic>?;
    return list?.map((e) => e.toString()).toSet() ?? <String>{};
  }

  static String? get lastChapterId => _box?.get(_lastChapterIdKey) as String?;
  static String? get lastSceneId => _box?.get(_lastSceneIdKey) as String?;

  static Future<void> saveProgress({
    required String chapterId,
    required String sceneId,
  }) async {
    await _box?.put(_lastChapterIdKey, chapterId);
    await _box?.put(_lastSceneIdKey, sceneId);
  }

  static Future<void> markChapterCompleted(String chapterId) async {
    final current = completedChapterIds..add(chapterId);
    await _box?.put(_completedChaptersKey, current.toList());
  }

  static Future<void> unlockMemory(String memoryId) async {
    final current = unlockedMemoryIds..add(memoryId);
    await _box?.put(_unlockedMemoriesKey, current.toList());
  }
}
