import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../models/game_state.dart';
import 'game_provider.dart';
import 'game_result_screen.dart';
import 'widgets/hint_button.dart';
import 'widgets/object_list_bar.dart';
import 'widgets/scene_viewer.dart';
import 'widgets/timer_widget.dart';

class GameScreen extends ConsumerStatefulWidget {
  final int levelNumber;

  const GameScreen({super.key, required this.levelNumber});

  @override
  ConsumerState<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends ConsumerState<GameScreen> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
      DeviceOrientation.portraitUp,
    ]);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final notifier = ref.read(gameNotifierProvider(widget.levelNumber).notifier);
    if (state == AppLifecycleState.paused) {
      notifier.pause();
    } else if (state == AppLifecycleState.resumed) {
      notifier.resume();
    }
  }

  @override
  Widget build(BuildContext context) {
    final gameState = ref.watch(gameNotifierProvider(widget.levelNumber));
    final notifier = ref.read(gameNotifierProvider(widget.levelNumber).notifier);

    // Navigate to result screen when game ends
    ref.listen<GameState>(gameNotifierProvider(widget.levelNumber), (prev, next) {
      if (prev?.status == GameStatus.playing &&
          (next.status == GameStatus.complete || next.status == GameStatus.timeUp)) {
        Navigator.of(context).push(MaterialPageRoute(
          builder: (_) => GameResultScreen(
            gameState: next,
            levelNumber: widget.levelNumber,
          ),
        ));
      }
    });

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Column(
          children: [
            _TopBar(
              levelNumber: widget.levelNumber,
              sceneName: gameState.level.sceneName,
              remainingSeconds: gameState.remainingSeconds,
              foundCount: gameState.foundCount,
              totalCount: gameState.totalCount,
            ),
            Expanded(
              child: SceneViewer(
                scenePath: gameState.level.scenePath,
                objects: gameState.objects,
                hintObjectId: gameState.hintObjectId,
                onTap: (pos, size) => notifier.onSceneTapped(pos, size),
              ),
            ),
            ObjectListBar(objects: gameState.objects),
            _BottomBar(
              hintsLeft: gameState.hintsLeft,
              score: gameState.score,
              onHint: () => notifier.useHint(),
              onWatchAd: () {
                // AdService rewarded ad — add hint on reward
                notifier.addHint();
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  final int levelNumber;
  final String sceneName;
  final int remainingSeconds;
  final int foundCount;
  final int totalCount;

  const _TopBar({
    required this.levelNumber,
    required this.sceneName,
    required this.remainingSeconds,
    required this.foundCount,
    required this.totalCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      color: AppColors.secondary,
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => context.pop(),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Level $levelNumber', style: AppTextStyles.caption),
                Text(sceneName,
                    style: AppTextStyles.body,
                    overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          Text(
            '$foundCount/$totalCount',
            style: AppTextStyles.body.copyWith(color: AppColors.gold),
          ),
          const SizedBox(width: 16),
          TimerWidget(remainingSeconds: remainingSeconds),
        ],
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  final int hintsLeft;
  final int score;
  final VoidCallback onHint;
  final VoidCallback onWatchAd;

  const _BottomBar({
    required this.hintsLeft,
    required this.score,
    required this.onHint,
    required this.onWatchAd,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      color: AppColors.secondary,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          HintButton(
            hintsLeft: hintsLeft,
            onTap: onHint,
            onWatchAd: onWatchAd,
          ),
          Row(
            children: [
              const Icon(Icons.star, color: AppColors.gold, size: 18),
              const SizedBox(width: 4),
              Text('$score', style: AppTextStyles.scoreText),
            ],
          ),
        ],
      ),
    );
  }
}
