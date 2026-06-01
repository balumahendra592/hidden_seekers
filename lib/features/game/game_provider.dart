import 'dart:async';
import 'package:flutter/painting.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/level_constants.dart';
import '../../data/level_repository.dart';
import '../../data/progress_repository.dart';
import '../../models/game_state.dart';
import '../../models/hidden_object.dart';

final levelRepositoryProvider = Provider<LevelRepository>((_) => LevelRepository());
final progressRepositoryProvider = Provider<ProgressRepository>((_) => ProgressRepository());

final gameNotifierProvider =
    StateNotifierProvider.family<GameNotifier, GameState, int>(
  (ref, levelNumber) {
    final repo = ref.read(levelRepositoryProvider);
    return GameNotifier(ref, repo.getLevel(levelNumber));
  },
);

class GameNotifier extends StateNotifier<GameState> {
  final Ref _ref;
  Timer? _timer;

  GameNotifier(this._ref, level) : super(GameState.initial(level)) {
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  void _tick() {
    if (state.status != GameStatus.playing) {
      _timer?.cancel();
      return;
    }
    if (state.remainingSeconds <= 0) {
      state = state.copyWith(status: GameStatus.timeUp);
      _timer?.cancel();
    } else {
      state = state.copyWith(remainingSeconds: state.remainingSeconds - 1);
    }
  }

  void onSceneTapped(Offset localPosition, Size sceneSize) {
    if (state.status != GameStatus.playing) return;

    final unfound = state.objects.where((o) => !o.isFound);
    HiddenObject? hit;
    for (final obj in unfound) {
      if (obj.contains(localPosition, sceneSize)) {
        hit = obj;
        break;
      }
    }

    if (hit != null) {
      final updated = state.objects
          .map((o) => o.id == hit!.id ? o.copyWith(isFound: true) : o)
          .toList();
      final bonus = LevelConstants.scorePerObject +
          state.remainingSeconds * LevelConstants.scoreBonusPerSecond;
      state = state.copyWith(
        objects: updated,
        score: state.score + bonus,
        clearHint: true,
      );
      _checkComplete();
    } else {
      state = state.copyWith(wrongTaps: state.wrongTaps + 1);
    }
  }

  void useHint() {
    if (state.hintsLeft <= 0 || state.status != GameStatus.playing) return;
    final unfound = state.objects.where((o) => !o.isFound).toList();
    if (unfound.isEmpty) return;

    final target = unfound.first;
    state = state.copyWith(
      hintsLeft: state.hintsLeft - 1,
      hintObjectId: target.id,
    );
  }

  void addHint() {
    state = state.copyWith(hintsLeft: state.hintsLeft + 1);
  }

  void _checkComplete() {
    if (state.allFound) {
      state = state.copyWith(status: GameStatus.complete);
      _timer?.cancel();
      _saveProgress();
    }
  }

  Future<void> _saveProgress() async {
    final progress = _ref.read(progressRepositoryProvider);
    final stars = state.starRating;
    await progress.saveStars(state.level.levelNumber, stars);
    await progress.addScore(state.score);
    await progress.unlockLevel(state.level.levelNumber + 1);
  }

  void pause() {
    if (state.status == GameStatus.playing) {
      _timer?.cancel();
      state = state.copyWith(status: GameStatus.paused);
    }
  }

  void resume() {
    if (state.status == GameStatus.paused) {
      state = state.copyWith(status: GameStatus.playing);
      _startTimer();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
