import 'hidden_object.dart';

class LevelModel {
  final int levelNumber;
  final String scenePath;
  final String sceneName;
  final String theme;
  final int timerSeconds;
  final List<HiddenObject> objects;

  const LevelModel({
    required this.levelNumber,
    required this.scenePath,
    required this.sceneName,
    required this.theme,
    required this.timerSeconds,
    required this.objects,
  });

  int get objectCount => objects.length;

  bool get isLocked => false; // resolved by ProgressRepository
}
