import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Lightweight wrapper around local persistence.
///
/// - [SharedPreferences] for non-sensitive cached data (last sync time,
///   onboarding completion flag, cached program ids, etc).
/// - [FlutterSecureStorage] for auth tokens and anything sensitive.
class LocalStorage {
  LocalStorage._();
  static final LocalStorage instance = LocalStorage._();

  final _secure = const FlutterSecureStorage();
  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  // --- Non-sensitive cache ---
  bool get hasCompletedOnboarding =>
      _prefs?.getBool('onboarding_complete') ?? false;

  Future<void> setOnboardingComplete(bool value) async {
    await init();
    await _prefs!.setBool('onboarding_complete', value);
  }

  // --- Secure storage ---
  Future<void> saveAuthToken(String token) =>
      _secure.write(key: 'auth_token', value: token);
  Future<String?> readAuthToken() => _secure.read(key: 'auth_token');
  Future<void> clearAuthToken() => _secure.delete(key: 'auth_token');

  // --- Notification preferences ---
  bool get workoutRemindersEnabled =>
      _prefs?.getBool('workout_reminders_enabled') ?? false;

  Future<void> setWorkoutRemindersEnabled(bool enabled) async {
    await init();
    await _prefs!.setBool('workout_reminders_enabled', enabled);
  }

  TimeOfDay get workoutReminderTime {
    final hour = _prefs?.getInt('workout_reminder_hour') ?? 18;
    final minute = _prefs?.getInt('workout_reminder_minute') ?? 0;
    return TimeOfDay(hour: hour, minute: minute);
  }

  Future<void> setWorkoutReminderTime(TimeOfDay time) async {
    await init();
    await _prefs!.setInt('workout_reminder_hour', time.hour);
    await _prefs!.setInt('workout_reminder_minute', time.minute);
  }

  // --- User Profile Data ---
  Future<void> saveName(String name) async {
    await init();
    await _prefs!.setString('user_name', name);
  }

  String get name => _prefs?.getString('user_name') ?? 'Guest';

  Future<void> saveEmail(String email) async {
    await init();
    await _prefs!.setString('user_email', email);
  }

  String get email => _prefs?.getString('user_email') ?? '';

  // --- Gamification Data ---

  /// Total XP earned by user
  Future<void> addXP(int amount) async {
    await init();
    final current = _prefs?.getInt('total_xp') ?? 0;
    await _prefs!.setInt('total_xp', current + amount);
  }

  int get totalXP => _prefs?.getInt('total_xp') ?? 0;

  /// Training sessions count
  Future<void> incrementSessionCount() async {
    await init();
    final current = _prefs?.getInt('total_sessions') ?? 0;
    await _prefs!.setInt('total_sessions', current + 1);
  }

  int get totalSessions => _prefs?.getInt('total_sessions') ?? 0;

  /// Current streak (consecutive days with training)
  int get currentStreak => _prefs?.getInt('current_streak') ?? 0;

  Future<void> setCurrentStreak(int days) async {
    await init();
    await _prefs!.setInt('current_streak', days);
  }

  /// Last training date (for streak calculation)
  String? get lastTrainingDate => _prefs?.getString('last_training_date');

  Future<void> setLastTrainingDate(String dateString) async {
    await init();
    await _prefs!.setString('last_training_date', dateString);
  }

  /// Average readiness score
  Future<void> recordReadinessScore(double score) async {
    await init();
    final count = _prefs?.getInt('readiness_record_count') ?? 0;
    final sum = _prefs?.getDouble('readiness_sum') ?? 0.0;
    await _prefs!.setInt('readiness_record_count', count + 1);
    await _prefs!.setDouble('readiness_sum', sum + score);
  }

  double get averageReadiness {
    final count = _prefs?.getInt('readiness_record_count') ?? 0;
    if (count == 0) return 0.0;
    final sum = _prefs?.getDouble('readiness_sum') ?? 0.0;
    return sum / count;
  }

  /// Highest readiness score
  double get highestReadiness => _prefs?.getDouble('highest_readiness') ?? 0.0;

  Future<void> recordReadinessScoreWithHighest(double score) async {
    await recordReadinessScore(score);
    final highest = highestReadiness;
    if (score > highest) {
      await init();
      await _prefs!.setDouble('highest_readiness', score);
    }
  }

  /// Earned badges
  List<String> get earnedBadges {
    final json = _prefs?.getString('earned_badges') ?? '[]';
    try {
      return (json.split(',').where((b) => b.isNotEmpty).toList());
    } catch (e) {
      return [];
    }
  }

  Future<void> saveBadges(List<String> badges) async {
    await init();
    await _prefs!.setString('earned_badges', badges.join(','));
  }

  /// Wearable connected status
  bool get hasConnectedWearable =>
      _prefs?.getBool('wearable_connected') ?? false;

  Future<void> setWearableConnected(bool connected) async {
    await init();
    await _prefs!.setBool('wearable_connected', connected);
  }

  /// Community engagement
  int get galleryPostCount => _prefs?.getInt('gallery_posts') ?? 0;

  Future<void> incrementGalleryPostCount() async {
    await init();
    final current = _prefs?.getInt('gallery_posts') ?? 0;
    await _prefs!.setInt('gallery_posts', current + 1);
  }

  int get challengesParticipated =>
      _prefs?.getInt('challenges_participated') ?? 0;

  Future<void> incrementChallengesParticipated() async {
    await init();
    final current = _prefs?.getInt('challenges_participated') ?? 0;
    await _prefs!.setInt('challenges_participated', current + 1);
  }

  /// Sleep tracking
  int get totalSleepHours => _prefs?.getInt('total_sleep_hours') ?? 0;

  Future<void> addSleepHours(int hours) async {
    await init();
    final current = _prefs?.getInt('total_sleep_hours') ?? 0;
    await _prefs!.setInt('total_sleep_hours', current + hours);
  }

  Future<void> clearUserData() async {
    await init();
    await _prefs!.remove('user_name');
    await _prefs!.remove('user_email');
    await _prefs!.remove('total_xp');
    await _prefs!.remove('total_sessions');
    await _prefs!.remove('current_streak');
    await _prefs!.remove('last_training_date');
    await _prefs!.remove('readiness_record_count');
    await _prefs!.remove('readiness_sum');
    await _prefs!.remove('highest_readiness');
    await _prefs!.remove('earned_badges');
    await _prefs!.remove('wearable_connected');
    await _prefs!.remove('gallery_posts');
    await _prefs!.remove('challenges_participated');
    await _prefs!.remove('total_sleep_hours');
    await clearAuthToken();
    await setOnboardingComplete(false);
  }
}
