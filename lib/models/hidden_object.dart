import 'package:flutter/painting.dart';

class HiddenObject {
  final String id;
  final String name;
  final String thumbnailPath;
  final Rect normalizedBounds; // 0.0–1.0 relative to scene dimensions
  bool isFound;

  HiddenObject({
    required this.id,
    required this.name,
    required this.thumbnailPath,
    required this.normalizedBounds,
    this.isFound = false,
  });

  bool contains(Offset tapPosition, Size sceneSize) {
    final rect = Rect.fromLTWH(
      normalizedBounds.left * sceneSize.width,
      normalizedBounds.top * sceneSize.height,
      normalizedBounds.width * sceneSize.width,
      normalizedBounds.height * sceneSize.height,
    );
    return rect.contains(tapPosition);
  }

  HiddenObject copyWith({bool? isFound}) {
    return HiddenObject(
      id: id,
      name: name,
      thumbnailPath: thumbnailPath,
      normalizedBounds: normalizedBounds,
      isFound: isFound ?? this.isFound,
    );
  }
}
