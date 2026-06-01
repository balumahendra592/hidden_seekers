import 'package:flutter/material.dart';
import 'package:vector_math/vector_math_64.dart' show Vector3;
import '../../../core/constants/level_constants.dart';
import '../../../models/hidden_object.dart';
import 'found_overlay.dart';

typedef TapCallback = void Function(Offset localPosition, Size sceneSize);

class SceneViewer extends StatefulWidget {
  final String scenePath;
  final String? hintObjectId;
  final List<HiddenObject> objects;
  final TapCallback onTap;

  const SceneViewer({
    super.key,
    required this.scenePath,
    required this.objects,
    required this.onTap,
    this.hintObjectId,
  });

  @override
  State<SceneViewer> createState() => _SceneViewerState();
}

class _SceneViewerState extends State<SceneViewer> {
  final TransformationController _transformCtrl = TransformationController();
  // Updated each build from LayoutBuilder — always current when _onTapDown fires
  Size _sceneSize = Size.zero;
  final List<_OverlayEntry> _overlays = [];
  // Position recorded on tapDown; processed on onTap to avoid triggering during pan
  Offset? _pendingImagePos;

  @override
  void dispose() {
    _transformCtrl.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    // Convert viewport coords → image coords by undoing the InteractiveViewer transform
    final Matrix4 inverse = Matrix4.inverted(_transformCtrl.value);
    final Vector3 v = inverse.transform3(
      Vector3(details.localPosition.dx, details.localPosition.dy, 0),
    );
    _pendingImagePos = Offset(v.x, v.y);

    // Immediate visual feedback at the viewport (screen) position
    setState(() {
      _overlays.add(
        _OverlayEntry(id: DateTime.now().hashCode, position: details.localPosition),
      );
    });
  }

  void _onTap() {
    // onTap fires only for confirmed taps (not pans), so game logic is safe here
    final pos = _pendingImagePos;
    _pendingImagePos = null;
    if (pos == null || _sceneSize == Size.zero) return;
    widget.onTap(pos, _sceneSize);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      // Assign without setState — we're already inside a build frame
      _sceneSize = constraints.biggest;

      return Stack(
        children: [
          GestureDetector(
            onTapDown: _onTapDown,
            onTap: _onTap,
            child: InteractiveViewer(
              transformationController: _transformCtrl,
              minScale: LevelConstants.minZoomScale,
              maxScale: LevelConstants.maxZoomScale,
              child: SizedBox.expand(
                child: Image.asset(
                  widget.scenePath,
                  // BoxFit.fill: image covers the full container with no letterboxing,
                  // keeping tap coords and normalizedBounds in the same coordinate space
                  fit: BoxFit.fill,
                  errorBuilder: (context, _, __) => Container(
                    color: Colors.grey[900],
                    child: const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.image_not_supported, size: 80, color: Colors.grey),
                          SizedBox(height: 12),
                          Text('Scene image not found',
                              style: TextStyle(color: Colors.grey)),
                          Text('Add scene PNG to assets/images/scenes/',
                              style: TextStyle(color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Hint circle overlay
          if (widget.hintObjectId != null) _buildHintOverlay(),
          // Tap feedback overlays
          ..._overlays.map((e) => FoundOverlay(
                key: ValueKey(e.id),
                position: e.position,
                onComplete: () {
                  setState(() => _overlays.remove(e));
                },
              )),
        ],
      );
    });
  }

  Widget _buildHintOverlay() {
    if (_sceneSize == Size.zero) return const SizedBox.shrink();

    final obj = widget.objects.firstWhere(
      (o) => o.id == widget.hintObjectId,
      orElse: () => widget.objects.first,
    );

    final cx = obj.normalizedBounds.center.dx * _sceneSize.width;
    final cy = obj.normalizedBounds.center.dy * _sceneSize.height;
    final r = (obj.normalizedBounds.width * _sceneSize.width).clamp(30.0, 80.0);

    return Positioned(
      left: cx - r,
      top: cy - r,
      child: _PulsingCircle(radius: r),
    );
  }
}

class _OverlayEntry {
  final int id;
  final Offset position;
  _OverlayEntry({required this.id, required this.position});
}

class _PulsingCircle extends StatefulWidget {
  final double radius;
  const _PulsingCircle({required this.radius});

  @override
  State<_PulsingCircle> createState() => _PulsingCircleState();
}

class _PulsingCircleState extends State<_PulsingCircle>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _anim = Tween<double>(begin: 0.85, end: 1.15).animate(_ctrl);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) => Transform.scale(
        scale: _anim.value,
        child: Container(
          width: widget.radius * 2,
          height: widget.radius * 2,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFFFEB3B), width: 3),
            color: const Color(0x33FFEB3B),
          ),
        ),
      ),
    );
  }
}
