import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class FoundOverlay extends StatefulWidget {
  final Offset position;
  final VoidCallback onComplete;

  const FoundOverlay({
    super.key,
    required this.position,
    required this.onComplete,
  });

  @override
  State<FoundOverlay> createState() => _FoundOverlayState();
}

class _FoundOverlayState extends State<FoundOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;
  late Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _scale = Tween<double>(begin: 0.3, end: 1.8).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _opacity = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.5, 1.0)),
    );
    _controller.forward().whenComplete(widget.onComplete);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: widget.position.dx - 40,
      top: widget.position.dy - 40,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (_, __) => Opacity(
          opacity: _opacity.value,
          child: Transform.scale(
            scale: _scale.value,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.success, width: 3),
                color: AppColors.foundOverlay,
              ),
              child: const Icon(
                Icons.check,
                color: AppColors.success,
                size: 36,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class WrongTapOverlay extends StatefulWidget {
  final Offset position;
  final VoidCallback onComplete;

  const WrongTapOverlay({
    super.key,
    required this.position,
    required this.onComplete,
  });

  @override
  State<WrongTapOverlay> createState() => _WrongTapOverlayState();
}

class _WrongTapOverlayState extends State<WrongTapOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _opacity = Tween<double>(begin: 1.0, end: 0.0).animate(_controller);
    _controller.forward().whenComplete(widget.onComplete);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: widget.position.dx - 20,
      top: widget.position.dy - 20,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (_, __) => Opacity(
          opacity: _opacity.value,
          child: const Icon(Icons.close, color: AppColors.error, size: 40),
        ),
      ),
    );
  }
}
