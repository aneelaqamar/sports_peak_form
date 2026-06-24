import '../models/exercise.dart';
import '../models/training_program.dart';

/// Mock data source for the Training feature.
///
/// Mirrors the shape the real backend's Core Service (Section 4) will
/// eventually return, so the UI/state layer doesn't need to change when
/// this is swapped for an [ApiClient]-backed implementation.
class TrainingRepository {
  static final exerciseLibrary = <Exercise>[
    const Exercise(
      id: 'ex_001',
      name: 'Barbell Back Squat',
      category: 'Strength',
      tags: ['leg day', 'strength'],
      difficulty: 'Intermediate',
      formCue: 'Brace your core and keep knees tracking over toes.',
      durationSeconds: 45,
      videoAsset:
          'https://storage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
    ),
    const Exercise(
      id: 'ex_002',
      name: 'Box Jumps',
      category: 'Plyometric',
      tags: ['leg day', 'power', 'HIIT'],
      difficulty: 'Advanced',
      formCue: 'Land softly with bent knees to absorb impact.',
      durationSeconds: 40,
      videoAsset:
          'https://storage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
    ),
    const Exercise(
      id: 'ex_003',
      name: 'Sled Sprints',
      category: 'Conditioning',
      tags: ['sprint', 'HIIT'],
      difficulty: 'Advanced',
      formCue: 'Drive through the balls of your feet, stay low.',
      durationSeconds: 45,
      videoAsset:
          'https://storage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4',
    ),
    const Exercise(
      id: 'ex_004',
      name: 'Hip Mobility Flow',
      category: 'Mobility',
      tags: ['recovery', 'mobility'],
      difficulty: 'Beginner',
      formCue: 'Move slowly through full range, avoid bouncing.',
      durationSeconds: 50,
      videoAsset:
          'https://storage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4',
    ),
    const Exercise(
      id: 'ex_005',
      name: 'Romanian Deadlift',
      category: 'Strength',
      tags: ['leg day', 'strength', 'hamstring'],
      difficulty: 'Intermediate',
      formCue: 'Hinge at the hips, keep the bar close to your shins.',
      durationSeconds: 40,
      videoAsset:
          'https://storage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4',
    ),
    const Exercise(
      id: 'ex_006',
      name: 'Plank Series',
      category: 'Core',
      tags: ['core', 'recovery'],
      difficulty: 'Beginner',
      formCue: 'Keep hips level, ribs down, glutes engaged.',
      durationSeconds: 35,
      videoAsset:
          'https://storage.googleapis.com/gtv-videos-bucket/sample/ForBiggerMeltdowns.mp4',
    ),
  ];

  Future<TrainingProgram> fetchActiveProgram() async {
    await Future.delayed(const Duration(milliseconds: 300));
    final today = DateTime.now();
    return TrainingProgram(
      id: 'prog_001',
      name: 'Sprint Performance — Build Phase',
      phase: 'Build Phase · Week 3 of 6',
      weeklyCompletionRate: 0.6,
      upcomingSessions: [
        TrainingSession(
          id: 'sess_today',
          title: 'Speed & Power Mini Session',
          focus: 'Acceleration & explosive movement',
          date: today,
          exercises: [
            SessionExercise(exercise: exerciseLibrary[1], sets: 1, reps: 6),
            SessionExercise(exercise: exerciseLibrary[2], sets: 1, reps: 1),
            SessionExercise(exercise: exerciseLibrary[5], sets: 1, reps: 1),
          ],
        ),
        TrainingSession(
          id: 'sess_tom',
          title: 'Recovery Flow',
          focus: 'Mobility and active reset',
          date: today.add(const Duration(days: 1)),
          exercises: [
            SessionExercise(exercise: exerciseLibrary[3], sets: 1, reps: 1),
            SessionExercise(exercise: exerciseLibrary[5], sets: 1, reps: 1),
          ],
        ),
        TrainingSession(
          id: 'sess_d3',
          title: 'Lower Body Boost',
          focus: 'Strength focus for the posterior chain',
          date: today.add(const Duration(days: 2)),
          exercises: [
            SessionExercise(exercise: exerciseLibrary[0], sets: 1, reps: 1),
            SessionExercise(exercise: exerciseLibrary[4], sets: 1, reps: 1),
          ],
        ),
      ],
    );
  }

  Future<List<Exercise>> fetchExerciseLibrary(
      {String? query, String? tag}) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return exerciseLibrary.where((e) {
      final matchesQuery = query == null ||
          query.isEmpty ||
          e.name.toLowerCase().contains(query.toLowerCase());
      final matchesTag = tag == null || tag == 'All' || e.tags.contains(tag);
      return matchesQuery && matchesTag;
    }).toList();
  }
}
