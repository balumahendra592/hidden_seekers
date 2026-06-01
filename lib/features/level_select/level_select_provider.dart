import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/level_repository.dart';
import '../../data/progress_repository.dart';
import '../game/game_provider.dart';

class LevelSelectState {
  final int unlockedLevel;
  final Map<int, int> starsPerLevel;
  final bool isLoading;

  const LevelSelectState({
    this.unlockedLevel = 1,
    this.starsPerLevel = const {},
    this.isLoading = true,
  });
}

final levelSelectProvider =
    StateNotifierProvider<LevelSelectNotifier, LevelSelectState>(
  (ref) => LevelSelectNotifier(
    ref.read(levelRepositoryProvider),
    ref.read(progressRepositoryProvider),
  ),
);

class LevelSelectNotifier extends StateNotifier<LevelSelectState> {
  final LevelRepository _levelRepo;
  final ProgressRepository _progressRepo;

  LevelSelectNotifier(this._levelRepo, this._progressRepo)
      : super(const LevelSelectState()) {
    _load();
  }

  Future<void> _load() async {
    final unlocked = await _progressRepo.getUnlockedLevel();
    final stars = await _progressRepo.getAllStars();
    state = LevelSelectState(
      unlockedLevel: unlocked,
      starsPerLevel: stars,
      isLoading: false,
    );
  }

  Future<void> refresh() => _load();

  int get totalLevels => _levelRepo.totalLevels;
}
