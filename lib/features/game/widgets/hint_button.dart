import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class HintButton extends StatelessWidget {
  final int hintsLeft;
  final VoidCallback onTap;
  final VoidCallback onWatchAd;

  const HintButton({
    super.key,
    required this.hintsLeft,
    required this.onTap,
    required this.onWatchAd,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: hintsLeft > 0 ? onTap : null,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: hintsLeft > 0 ? AppColors.accent : AppColors.cardBg,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.lightbulb_outline, color: Colors.white, size: 18),
                const SizedBox(width: 4),
                Text(
                  'Hint ($hintsLeft)',
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                ),
              ],
            ),
          ),
        ),
        if (hintsLeft == 0) ...[
          const SizedBox(width: 6),
          GestureDetector(
            onTap: onWatchAd,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.gold.withAlpha(30),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.gold),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.play_circle_outline, color: AppColors.gold, size: 18),
                  SizedBox(width: 4),
                  Text('+1', style: TextStyle(color: AppColors.gold, fontSize: 13)),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
