/// Logic for calculating user level based on training history and performance
class LevelProgressionLogic {
  /// XP required for each level
  static const List<int> xpThresholds = [
    0, // Level 0 (start)
    100, // Level 1: 100 XP
    250, // Level 2: 250 XP total
    450, // Level 3: 450 XP total
    700, // Level 4: 700 XP total
    1000, // Level 5: 1000 XP total
    1350, // Level 6: 1350 XP total
    1750, // Level 7: 1750 XP total
    2200, // Level 8: 2200 XP total
    2700, // Level 9: 2700 XP total
    3250, // Level 10: 3250 XP total
    3850, // Level 11: 3850 XP total
    4500, // Level 12: 4500 XP total
    5200, // Level 13: 5200 XP total
    5950, // Level 14: 5950 XP total
    6750, // Level 15: 6750 XP total
    7600, // Level 16: 7600 XP total
    8500, // Level 17: 8500 XP total
    9450, // Level 18: 9450 XP total
    10450, // Level 19: 10450 XP total
    11500, // Level 20: 11500 XP total
  ];

  /// Calculate current level based on total XP
  static int getLevelFromXP(int totalXP) {
    for (int i = xpThresholds.length - 1; i >= 0; i--) {
      if (totalXP >= xpThresholds[i]) {
        return i;
      }
    }
    return 0;
  }

  /// Get XP required for next level
  static int getXPForNextLevel(int currentLevel) {
    if (currentLevel >= xpThresholds.length - 1) {
      return xpThresholds.last; // Max level
    }
    return xpThresholds[currentLevel + 1];
  }

  /// Get current level's XP threshold
  static int getXPForCurrentLevel(int currentLevel) {
    if (currentLevel >= xpThresholds.length) {
      return xpThresholds.last;
    }
    return xpThresholds[currentLevel];
  }

  /// Calculate progress to next level (0.0 - 1.0)
  static double getProgressToNextLevel(int totalXP, int currentLevel) {
    if (currentLevel >= xpThresholds.length - 1) {
      return 1.0; // Max level reached
    }

    final currentThreshold = xpThresholds[currentLevel];
    final nextThreshold = xpThresholds[currentLevel + 1];
    final xpInCurrentLevel = totalXP - currentThreshold;
    final xpNeeded = nextThreshold - currentThreshold;

    if (xpNeeded <= 0) return 1.0;
    return (xpInCurrentLevel / xpNeeded).clamp(0.0, 1.0);
  }

  /// Calculate XP earned from a training session
  static int calculateSessionXP({
    required int sessionDurationMinutes,
    required double performanceScore, // 0.0 - 1.0
    required double readinessScore, // 0.0 - 100.0
  }) {
    // Base XP from duration (1 XP per minute, capped at 60 minutes)
    int baseXP = (sessionDurationMinutes.clamp(0, 60)).toInt();

    // Performance bonus (up to 20% bonus)
    int performanceBonus = (baseXP * (performanceScore * 0.2)).toInt();

    // Readiness bonus (5 XP for every 20 points above 50)
    int readinessBonus = 0;
    if (readinessScore > 50) {
      readinessBonus = ((readinessScore - 50) / 20 * 5).toInt();
    }

    return baseXP + performanceBonus + readinessBonus;
  }

  /// Get color for level display
  static int getLevelColor(int level) {
    if (level < 5) return 0xFF6B7280; // Gray - Novice
    if (level < 10) return 0xFF3B82F6; // Blue - Intermediate
    if (level < 15) return 0xFF8B5CF6; // Purple - Advanced
    if (level < 20) return 0xFFF59E0B; // Amber - Expert
    return 0xFFEF4444; // Red - Master
  }

  /// Get level name
  static String getLevelName(int level) {
    if (level < 5) return 'Novice';
    if (level < 10) return 'Intermediate';
    if (level < 15) return 'Advanced';
    if (level < 20) return 'Expert';
    return 'Master';
  }
}
