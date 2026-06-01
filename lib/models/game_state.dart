import 'hidden_object.dart';
import 'level_model.dart';

enum GameStatus { playing, complete, timeUp, paused }

class GameState {
  final LevelModel level;
  final List<HiddenObject> objects;
  final int remainingSeconds;
  final int score;
  final int wrongTaps;
  final int hintsLeft;
  final GameStatus status;
  final String? hintObjectId; // id of object currently highlighted by hint

  const GameState({
    required this.level,
    required this.objects,
    required this.remainingSeconds,
    required this.score,
    required this.wrongTaps,
    required this.hintsLeft,
    required this.status,
    this.hintObjectId,
  });

  factory GameState.initial(LevelModel level) {
    return GameState(
      level: level,
      objects: List.from(level.objects),
      remainingSeconds: level.timerSeconds,
      score: 0,
      wrongTaps: 0,
      hintsLeft: 3,
      status: GameStatus.playing,
    );
  }

  int get foundCount => objects.where((o) => o.isFound).length;
  int get totalCount => objects.length;
  bool get allFound => objects.every((o) => o.isFound);

  int get starRating {
    if (status != GameStatus.complete) return 0;
    final pct = remainingSeconds / level.timerSeconds;
    if (pct > 0.5) return 3;
    if (pct >= 0.1) return 2;
    return 1;
  }

  GameState copyWith({
    List<HiddenObject>? objects,
    int? remainingSeconds,
    int? score,
    int? wrongTaps,
    int? hintsLeft,
    GameStatus? status,
    String? hintObjectId,
    bool clearHint = false,
  }) {
    return GameState(
      level: level,
      objects: objects ?? this.objects,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      score: score ?? this.score,
      wrongTaps: wrongTaps ?? this.wrongTaps,
      hintsLeft: hintsLeft ?? this.hintsLeft,
      status: status ?? this.status,
      hintObjectId: clearHint ? null : (hintObjectId ?? this.hintObjectId),
    );
  }
}
