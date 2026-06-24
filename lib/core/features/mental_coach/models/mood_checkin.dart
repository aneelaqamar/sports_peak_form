/// A daily mindset check-in (Section 5.5 of the proposal).
class MoodCheckIn {
  final DateTime date;
  final int mood; // 1-5
  final int stressLevel; // 1-5
  final String? note;

  const MoodCheckIn({required this.date, required this.mood, required this.stressLevel, this.note});
}

/// A guided audio/mental-performance session.
class GuidedSession {
  final String id;
  final String title;
  final String category; // Focus, Breathing, Visualization, Recovery Mindset
  final int durationMinutes;

  const GuidedSession({
    required this.id,
    required this.title,
    required this.category,
    required this.durationMinutes,
  });
}
