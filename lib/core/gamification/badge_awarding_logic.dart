/// Logic for awarding badges based on user activity
class BadgeAwardingLogic {
  /// Evaluate which badges should be awarded based on user metrics
  static List<String> calculateEarnedBadges({
    required int totalSessions,
    required int currentStreak,
    required double avgReadiness,
    required double highestReadiness,
    required bool hasConnectedWearable,
    required int communityPostCount,
    required int challengesParticipated,
    required int totalSleepHours,
  }) {
    final earnedBadges = <String>[];

    // Streak badges
    if (currentStreak >= 3) {
      earnedBadges.add('streak_3');
    }
    if (currentStreak >= 7) {
      earnedBadges.add('streak_7');
    }
    if (currentStreak >= 30) {
      earnedBadges.add('streak_30');
    }

    // Performance badges - based on total sessions
    if (totalSessions >= 5) {
      earnedBadges.add('performance_5_sessions');
    }
    if (totalSessions >= 10) {
      earnedBadges.add('performance_10_sessions');
    }
    if (totalSessions >= 25) {
      earnedBadges.add('performance_25_sessions');
    }
    if (totalSessions >= 50) {
      earnedBadges.add('performance_50_sessions');
    }

    // Mindset badges - based on readiness
    if (highestReadiness >= 85) {
      earnedBadges.add('mindset_meditation');
    }
    if (avgReadiness >= 80) {
      earnedBadges.add('mindset_consistency');
    }

    // Community badges
    if (communityPostCount > 0) {
      earnedBadges.add('community_first_post');
    }
    if (challengesParticipated >= 3) {
      earnedBadges.add('community_team_player');
    }

    // Wellness badges
    if (totalSleepHours >= 50) {
      earnedBadges.add('wellness_recovery');
    }
    if (hasConnectedWearable) {
      earnedBadges.add('wellness_connected');
    }

    return earnedBadges;
  }

  /// Get display name for current level
  static String getLevelName(int level) {
    if (level < 5) return 'Novice';
    if (level < 10) return 'Intermediate';
    if (level < 15) return 'Advanced';
    if (level < 20) return 'Expert';
    return 'Master';
  }

  /// Get color for level display (could be used in UI)
  static int getLevelColor(int level) {
    if (level < 5) return 0xFF6B7280; // Gray
    if (level < 10) return 0xFF3B82F6; // Blue
    if (level < 15) return 0xFF8B5CF6; // Purple
    if (level < 20) return 0xFFF59E0B; // Amber
    return 0xFFEF4444; // Red
  }
}
