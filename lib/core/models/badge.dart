import 'package:flutter/foundation.dart';

/// Badge model with metadata for gamification
@immutable
class Badge {
  final String id;
  final String name;
  final String emoji;
  final String description;
  final BadgeCategory category;

  const Badge({
    required this.id,
    required this.name,
    required this.emoji,
    required this.description,
    required this.category,
  });
}

enum BadgeCategory {
  streak, // Based on consecutive training days
  performance, // Based on performance milestones
  mindset, // Based on mental readiness scores
  community, // Based on social engagement
  wellness, // Based on biometric metrics
}

/// Badge definitions - all possible badges in the app
class BadgeDefinitions {
  static const List<Badge> allBadges = [
    // Streak badges
    Badge(
      id: 'streak_3',
      name: '3-Day Streak',
      emoji: '🔥',
      description: 'Complete 3 consecutive training days',
      category: BadgeCategory.streak,
    ),
    Badge(
      id: 'streak_7',
      name: '7-Day Streak',
      emoji: '🔥',
      description: 'Complete 7 consecutive training days',
      category: BadgeCategory.streak,
    ),
    Badge(
      id: 'streak_30',
      name: '30-Day Streak',
      emoji: '🔥',
      description: 'Complete 30 consecutive training days',
      category: BadgeCategory.streak,
    ),

    // Performance badges
    Badge(
      id: 'performance_5_sessions',
      name: 'Getting Started',
      emoji: '🚀',
      description: 'Complete 5 training sessions',
      category: BadgeCategory.performance,
    ),
    Badge(
      id: 'performance_10_sessions',
      name: 'Dedicated',
      emoji: '💪',
      description: 'Complete 10 training sessions',
      category: BadgeCategory.performance,
    ),
    Badge(
      id: 'performance_25_sessions',
      name: 'Committed',
      emoji: '⚡',
      description: 'Complete 25 training sessions',
      category: BadgeCategory.performance,
    ),
    Badge(
      id: 'performance_50_sessions',
      name: 'Elite Trainer',
      emoji: '🏅',
      description: 'Complete 50 training sessions',
      category: BadgeCategory.performance,
    ),

    // Mindset badges
    Badge(
      id: 'mindset_meditation',
      name: 'Mindset Pro',
      emoji: '🧠',
      description: 'Achieve 85+ readiness score',
      category: BadgeCategory.mindset,
    ),
    Badge(
      id: 'mindset_consistency',
      name: 'Mental Athlete',
      emoji: '🎯',
      description: 'Maintain 80+ average readiness',
      category: BadgeCategory.mindset,
    ),

    // Community badges
    Badge(
      id: 'community_first_post',
      name: 'Community Member',
      emoji: '🤝',
      description: 'Share your first post in the gallery',
      category: BadgeCategory.community,
    ),
    Badge(
      id: 'community_team_player',
      name: 'Team Player',
      emoji: '👥',
      description: 'Join and participate in 3 challenges',
      category: BadgeCategory.community,
    ),

    // Wellness badges
    Badge(
      id: 'wellness_recovery',
      name: 'Recovery Master',
      emoji: '😴',
      description: 'Log 50+ hours of sleep',
      category: BadgeCategory.wellness,
    ),
    Badge(
      id: 'wellness_connected',
      name: 'Connected Athlete',
      emoji: '⌚',
      description: 'Connect a wearable device',
      category: BadgeCategory.wellness,
    ),
  ];

  static Badge? getBadgeById(String id) {
    try {
      return allBadges.firstWhere((b) => b.id == id);
    } catch (e) {
      return null;
    }
  }
}
