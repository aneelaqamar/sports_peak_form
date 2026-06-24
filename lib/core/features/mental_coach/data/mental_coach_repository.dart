import '../models/mood_checkin.dart';

class MentalCoachRepository {
  static const sessions = [
    GuidedSession(id: 'gs_001', title: 'Pre-Competition Focus', category: 'Focus', durationMinutes: 8),
    GuidedSession(id: 'gs_002', title: 'Box Breathing Reset', category: 'Breathing', durationMinutes: 5),
    GuidedSession(id: 'gs_003', title: 'Visualize Your Best Race', category: 'Visualization', durationMinutes: 10),
    GuidedSession(id: 'gs_004', title: 'Bouncing Back After a Setback', category: 'Recovery Mindset', durationMinutes: 7),
  ];

  Future<List<GuidedSession>> fetchSessions() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return sessions;
  }

  Future<List<MoodCheckIn>> fetchRecentCheckIns() async {
    await Future.delayed(const Duration(milliseconds: 200));
    final now = DateTime.now();
    return [
      MoodCheckIn(date: now.subtract(const Duration(days: 2)), mood: 4, stressLevel: 2),
      MoodCheckIn(date: now.subtract(const Duration(days: 1)), mood: 3, stressLevel: 3),
      MoodCheckIn(date: now, mood: 4, stressLevel: 2, note: 'Felt strong and focused today.'),
    ];
  }
}
