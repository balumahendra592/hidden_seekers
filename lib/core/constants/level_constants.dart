class LevelConstants {
  static const int totalLevels = 55;
  static const int defaultHints = 3;
  static const double minZoomScale = 1.0;
  static const double maxZoomScale = 3.0;
  static const int timerWarningThreshold = 15; // seconds
  static const int interstitialEveryNLevels = 3;
  static const int scorePerObject = 100;
  static const int scoreBonusPerSecond = 2;

  static int objectsForLevel(int level) {
    return 20 + ((level - 1) ~/ 5) * 3;
  }

  static int timerForLevel(int level) {
    // Special override for L50 (dragon hoard) which is 120s in plan
    if (level == 50) return 120;
    return 300 - (level - 1) * 4;
  }
}
