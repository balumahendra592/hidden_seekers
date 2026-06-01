import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import 'level_select_provider.dart';

class LevelSelectScreen extends ConsumerWidget {
  const LevelSelectScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(levelSelectProvider);

    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor: AppColors.secondary,
        title: const Text('Select Level', style: AppTextStyles.headline3),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.pop(),
        ),
      ),
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator(color: AppColors.accent))
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.85,
              ),
              itemCount: ref.read(levelSelectProvider.notifier).totalLevels,
              itemBuilder: (context, index) {
                final levelNum = index + 1;
                final isUnlocked = levelNum <= state.unlockedLevel;
                final stars = state.starsPerLevel[levelNum] ?? 0;
                return _LevelCard(
                  levelNumber: levelNum,
                  isUnlocked: isUnlocked,
                  stars: stars,
                  onTap: isUnlocked
                      ? () => context.push('/game/$levelNum')
                      : null,
                );
              },
            ),
    );
  }
}

class _LevelCard extends StatelessWidget {
  final int levelNumber;
  final bool isUnlocked;
  final int stars;
  final VoidCallback? onTap;

  const _LevelCard({
    required this.levelNumber,
    required this.isUnlocked,
    required this.stars,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: isUnlocked ? AppColors.cardBg : AppColors.primary,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isUnlocked ? AppColors.surface : Colors.grey[800]!,
            width: 1.5,
          ),
          boxShadow: isUnlocked
              ? [BoxShadow(color: AppColors.accent.withAlpha(30), blurRadius: 8)]
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (!isUnlocked)
              const Icon(Icons.lock, color: Colors.grey, size: 22)
            else ...[
              Text(
                '$levelNumber',
                style: AppTextStyles.headline3.copyWith(
                  color: isUnlocked ? AppColors.textPrimary : Colors.grey,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (i) => Icon(
                  i < stars ? Icons.star : Icons.star_border,
                  color: AppColors.gold,
                  size: 12,
                )),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
