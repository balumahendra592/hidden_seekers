import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/level_constants.dart';

class TimerWidget extends StatelessWidget {
  final int remainingSeconds;

  const TimerWidget({super.key, required this.remainingSeconds});

  String _format(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final isWarning = remainingSeconds <= LevelConstants.timerWarningThreshold;
    final color = isWarning ? AppColors.timerWarning : AppColors.timerNormal;

    Widget text = Text(
      _format(remainingSeconds),
      style: AppTextStyles.timerLarge.copyWith(color: color),
    );

    if (isWarning) {
      text = text
          .animate(onPlay: (c) => c.repeat(reverse: true))
          .scaleXY(end: 1.15, duration: 500.ms);
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.timer_outlined, color: color, size: 20),
        const SizedBox(width: 4),
        text,
      ],
    );
  }
}
