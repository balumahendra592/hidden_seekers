import 'package:shared_preferences/shared_preferences.dart';

class ProgressRepository {
  static const String _keyUnlocked = 'unlocked_level';
  static const String _keyStars = 'stars_';
  static const String _keyScore = 'total_score';

  Future<int> getUnlockedLevel() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyUnlocked) ?? 1;
  }

  Future<void> unlockLevel(int level) async {
    final prefs = await SharedPreferences.getInstance();
    final current = prefs.getInt(_keyUnlocked) ?? 1;
    if (level > current) {
      await prefs.setInt(_keyUnlocked, level);
    }
  }

  Future<int> getStars(int levelNumber) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt('$_keyStars$levelNumber') ?? 0;
  }

  Future<void> saveStars(int levelNumber, int stars) async {
    final prefs = await SharedPreferences.getInstance();
    final existing = prefs.getInt('$_keyStars$levelNumber') ?? 0;
    if (stars > existing) {
      await prefs.setInt('$_keyStars$levelNumber', stars);
    }
  }

  Future<int> getTotalScore() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyScore) ?? 0;
  }

  Future<void> addScore(int delta) async {
    final prefs = await SharedPreferences.getInstance();
    final current = prefs.getInt(_keyScore) ?? 0;
    await prefs.setInt(_keyScore, current + delta);
  }

  Future<Map<int, int>> getAllStars() async {
    final prefs = await SharedPreferences.getInstance();
    final Map<int, int> result = {};
    for (int i = 1; i <= 55; i++) {
      result[i] = prefs.getInt('$_keyStars$i') ?? 0;
    }
    return result;
  }
}
