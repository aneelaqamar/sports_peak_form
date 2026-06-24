import 'exercise.dart';

/// A single day's training session within a program.
class TrainingSession {
  final String id;
  final String title;
  final String focus; // e.g. "Speed & Power"
  final DateTime date;
  final List<SessionExercise> exercises;
  final bool completed;

  const TrainingSession({
    required this.id,
    required this.title,
    required this.focus,
    required this.date,
    required this.exercises,
    this.completed = false,
  });

  int get estimatedMinutes {
    final totalSeconds = exercises.fold<int>(
        0, (sum, item) => sum + item.exercise.durationSeconds * item.sets);
    return (totalSeconds / 60).ceil().clamp(1, 10);
  }
}

/// The athlete's active multi-week training program, adapted based on
/// progress and readiness (Section 5.1 of the proposal).
class TrainingProgram {
  final String id;
  final String name;
  final String phase; // e.g. "Build Phase — Week 3 of 6"
  final double weeklyCompletionRate; // 0.0 - 1.0
  final List<TrainingSession> upcomingSessions;

  const TrainingProgram({
    required this.id,
    required this.name,
    required this.phase,
    required this.weeklyCompletionRate,
    required this.upcomingSessions,
  });
}
