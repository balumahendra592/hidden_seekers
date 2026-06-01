import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../models/hidden_object.dart';

class ObjectListBar extends StatelessWidget {
  final List<HiddenObject> objects;

  const ObjectListBar({super.key, required this.objects});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      color: AppColors.secondary,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        itemCount: objects.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final obj = objects[index];
          return _ObjectChip(object: obj);
        },
      ),
    );
  }
}

class _ObjectChip extends StatelessWidget {
  final HiddenObject object;

  const _ObjectChip({required this.object});

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: object.isFound ? 0.4 : 1.0,
      child: Container(
        width: 70,
        decoration: BoxDecoration(
          color: object.isFound ? AppColors.success.withAlpha(40) : AppColors.cardBg,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: object.isFound ? AppColors.success : AppColors.surface,
            width: 1.5,
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _thumbnail(),
                const SizedBox(height: 2),
                Text(
                  object.name,
                  style: AppTextStyles.objectLabel,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
            if (object.isFound)
              const Icon(Icons.check_circle, color: AppColors.success, size: 18),
          ],
        ),
      ),
    );
  }

  Widget _thumbnail() {
    return SizedBox(
      width: 40,
      height: 40,
      child: Image.asset(
        object.thumbnailPath,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => Icon(
          Icons.help_outline,
          color: AppColors.textSecondary,
          size: 30,
        ),
      ),
    );
  }
}
