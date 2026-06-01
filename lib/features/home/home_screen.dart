import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(),
            _Logo(),
            const SizedBox(height: 48),
            _MenuButtons(),
            const Spacer(flex: 2),
            _BannerAdPlaceholder(),
          ],
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Icon(Icons.search, size: 80, color: AppColors.accent)
            .animate()
            .fadeIn(duration: 600.ms)
            .scale(begin: const Offset(0.5, 0.5)),
        const SizedBox(height: 16),
        const Text('Hidden Seekers', style: AppTextStyles.headline1)
            .animate()
            .fadeIn(delay: 300.ms, duration: 600.ms)
            .slideY(begin: 0.3, end: 0),
        const Text('Mystery Objects', style: AppTextStyles.bodySecondary)
            .animate()
            .fadeIn(delay: 500.ms, duration: 600.ms),
      ],
    );
  }
}

class _MenuButtons extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _MenuButton(
          label: 'Play',
          icon: Icons.play_arrow_rounded,
          color: AppColors.accent,
          onTap: () => context.push('/levels'),
        )
            .animate()
            .fadeIn(delay: 400.ms, duration: 500.ms)
            .slideX(begin: -0.2, end: 0),
        const SizedBox(height: 16),
        _MenuButton(
          label: 'Settings',
          icon: Icons.settings_outlined,
          color: AppColors.surface,
          onTap: () => context.push('/settings'),
        )
            .animate()
            .fadeIn(delay: 550.ms, duration: 500.ms)
            .slideX(begin: 0.2, end: 0),
      ],
    );
  }
}

class _MenuButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _MenuButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      child: ElevatedButton.icon(
        icon: Icon(icon, size: 24),
        label: Text(label, style: const TextStyle(fontSize: 18)),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 4,
        ),
        onPressed: onTap,
      ),
    );
  }
}

class _BannerAdPlaceholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 50,
      color: AppColors.cardBg,
      child: const Center(
        child: Text(
          'Ad Banner',
          style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
        ),
      ),
    );
  }
}
