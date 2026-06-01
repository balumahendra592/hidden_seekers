import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../models/game_state.dart';

class GameResultScreen extends StatelessWidget {
  final GameState gameState;
  final int levelNumber;

  const GameResultScreen({
    super.key,
    required this.gameState,
    required this.levelNumber,
  });

  bool get _isComplete => gameState.status == GameStatus.complete;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(24),
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: AppColors.secondary,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: AppColors.accent.withAlpha(60),
                blurRadius: 30,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                _isComplete ? Icons.emoji_events : Icons.timer_off,
                size: 80,
                color: _isComplete ? AppColors.gold : AppColors.error,
              ),
              const SizedBox(height: 16),
              Text(
                _isComplete ? 'Level Complete!' : 'Time\'s Up!',
                style: AppTextStyles.headline1,
              ),
              const SizedBox(height: 8),
              Text(
                gameState.level.sceneName,
                style: AppTextStyles.bodySecondary,
              ),
              const SizedBox(height: 24),
              if (_isComplete) ...[
                _StarRow(stars: gameState.starRating),
                const SizedBox(height: 16),
                _StatRow(label: 'Objects Found', value: '${gameState.foundCount}/${gameState.totalCount}'),
                _StatRow(label: 'Score', value: '${gameState.score}'),
                _StatRow(
                  label: 'Time Left',
                  value: _formatTime(gameState.remainingSeconds),
                ),
              ] else ...[
                Text(
                  'You found ${gameState.foundCount} of ${gameState.totalCount} objects',
                  style: AppTextStyles.body,
                  textAlign: TextAlign.center,
                ),
              ],
              const SizedBox(height: 32),
              _ActionButtons(
                isComplete: _isComplete,
                levelNumber: levelNumber,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatTime(int s) {
    return '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';
  }
}

class _StarRow extends StatelessWidget {
  final int stars;

  const _StarRow({required this.stars});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (i) {
        return Icon(
          i < stars ? Icons.star : Icons.star_border,
          color: AppColors.gold,
          size: 48,
        );
      }),
    );
  }
}

class _StatRow extends StatelessWidget {
  final String label;
  final String value;

  const _StatRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.bodySecondary),
          Text(value, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class _ActionButtons extends StatelessWidget {
  final bool isComplete;
  final int levelNumber;

  const _ActionButtons({required this.isComplete, required this.levelNumber});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (isComplete && levelNumber < 55)
          _Button(
            label: 'Next Level',
            icon: Icons.arrow_forward,
            color: AppColors.accent,
            onTap: () {
              context.pop(); // pop result
              context.pop(); // pop current game
              context.push('/game/${levelNumber + 1}');
            },
          ),
        const SizedBox(height: 10),
        _Button(
          label: 'Retry',
          icon: Icons.refresh,
          color: AppColors.surface,
          onTap: () {
            context.pop(); // pop result
            context.pop(); // pop current game
            context.push('/game/$levelNumber');
          },
        ),
        const SizedBox(height: 10),
        _Button(
          label: 'Level Select',
          icon: Icons.grid_view,
          color: AppColors.cardBg,
          onTap: () {
            context.pop();
            context.go('/levels');
          },
        ),
      ],
    );
  }
}

class _Button extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _Button({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        icon: Icon(icon),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: onTap,
      ),
    );
  }
}
