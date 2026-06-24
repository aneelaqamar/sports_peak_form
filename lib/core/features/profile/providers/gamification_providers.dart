import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../gamification/badge_awarding_logic.dart';
import '../../../gamification/level_progression_logic.dart';
import '../../../models/badge.dart';
import '../../../storage/local_storage.dart';

/// Provider that calculates earned badges in real-time
final earnedBadgesProvider = StateProvider<List<Badge>>((ref) {
  final localStorage = LocalStorage.instance;

  final earnedBadgeIds = BadgeAwardingLogic.calculateEarnedBadges(
    totalSessions: localStorage.totalSessions,
    currentStreak: localStorage.currentStreak,
    avgReadiness: localStorage.averageReadiness,
    highestReadiness: localStorage.highestReadiness,
    hasConnectedWearable: localStorage.hasConnectedWearable,
    communityPostCount: localStorage.galleryPostCount,
    challengesParticipated: localStorage.challengesParticipated,
    totalSleepHours: localStorage.totalSleepHours,
  );

  // Convert IDs to Badge objects
  final badges = earnedBadgeIds
      .map((id) => BadgeDefinitions.getBadgeById(id))
      .whereType<Badge>()
      .toList();

  return badges;
});

/// Provider for user level
final userLevelProvider = StateProvider<int>((ref) {
  final totalXP = LocalStorage.instance.totalXP;
  return LevelProgressionLogic.getLevelFromXP(totalXP);
});

/// Provider for XP progress to next level
final xpProgressProvider = StateProvider<double>((ref) {
  final totalXP = LocalStorage.instance.totalXP;
  final level = ref.watch(userLevelProvider);
  return LevelProgressionLogic.getProgressToNextLevel(totalXP, level);
});

/// Provider for current level name
final levelNameProvider = StateProvider<String>((ref) {
  final level = ref.watch(userLevelProvider);
  return LevelProgressionLogic.getLevelName(level);
});

/// Provider for XP to next level
final xpToNextLevelProvider = StateProvider<int>((ref) {
  final level = ref.watch(userLevelProvider);
  return LevelProgressionLogic.getXPForNextLevel(level);
});

/// Provider for current XP
final currentXPProvider = StateProvider<int>((ref) {
  return LocalStorage.instance.totalXP;
});

/// Provider for total training sessions
final totalSessionsProvider = StateProvider<int>((ref) {
  return LocalStorage.instance.totalSessions;
});

/// Provider for current streak
final currentStreakProvider = StateProvider<int>((ref) {
  return LocalStorage.instance.currentStreak;
});
