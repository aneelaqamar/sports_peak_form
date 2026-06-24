import 'package:flutter/foundation.dart';
import '../storage/local_storage.dart';

/// Core athlete profile shared across feature modules.
@immutable
class AppUser {
  final String id;
  final String name;
  final String sport;
  final String position;
  final String experienceLevel;
  final int age;
  final String height;
  final String weight;
  final int level; // Progressive level (starts at 0)
  final int xp;
  final List<String> badges; // Earned badges
  final List<String> goals;
  final List<String> injuryHistory;
  final String avatarInitials;

  const AppUser({
    required this.id,
    required this.name,
    required this.sport,
    required this.position,
    required this.experienceLevel,
    required this.age,
    required this.height,
    required this.weight,
    required this.level,
    required this.xp,
    required this.badges,
    required this.goals,
    required this.injuryHistory,
    required this.avatarInitials,
  });

  static AppUser get demo => AppUser(
        id: 'u_demo_001',
        name: LocalStorage.instance.name.isEmpty
            ? 'Athlete'
            : LocalStorage.instance.name,
        sport: 'Track & Field',
        position: 'Sprinter',
        experienceLevel: 'Advanced',
        age: 24,
        height: '5\'10"',
        weight: '165 lbs',
        level: 0, // Start at level 0
        xp: 0,
        badges: const [], // No badges by default
        goals: const [
          'Improve 100m time',
          'Stay injury-free this season',
          'Build mental consistency'
        ],
        injuryHistory: const [],
        avatarInitials: 'AK',
      );
}
