/// A single exercise in the library, with the metadata needed to render
/// the video demo, form cues, and difficulty variants described in the
/// proposal's Personalized Training Engine section.
class Exercise {
  final String id;
  final String name;
  final String category; // e.g. Strength, Mobility, Plyometric, Conditioning
  final List<String> tags; // e.g. leg day, HIIT
  final String difficulty; // Beginner / Intermediate / Advanced
  final String formCue;
  final int durationSeconds;
  final String videoAsset;

  const Exercise({
    required this.id,
    required this.name,
    required this.category,
    required this.tags,
    required this.difficulty,
    required this.formCue,
    required this.durationSeconds,
    required this.videoAsset,
  });
}

/// One scheduled exercise inside a training session, with target
/// sets/reps and a flag for completion during the session player.
class SessionExercise {
  final Exercise exercise;
  final int sets;
  final int reps;
  final bool completed;

  const SessionExercise({
    required this.exercise,
    required this.sets,
    required this.reps,
    this.completed = false,
  });

  SessionExercise copyWith({bool? completed}) => SessionExercise(
        exercise: exercise,
        sets: sets,
        reps: reps,
        completed: completed ?? this.completed,
      );
}
