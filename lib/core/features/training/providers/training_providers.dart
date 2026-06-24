import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/training_repository.dart';
import '../models/exercise.dart';
import '../models/training_program.dart';

final trainingRepositoryProvider = Provider<TrainingRepository>((ref) => TrainingRepository());

final activeProgramProvider = FutureProvider<TrainingProgram>((ref) {
  return ref.watch(trainingRepositoryProvider).fetchActiveProgram();
});

final exerciseLibraryQueryProvider = StateProvider<String>((ref) => '');
final exerciseLibraryTagProvider = StateProvider<String>((ref) => 'All');

final exerciseLibraryProvider = FutureProvider<List<Exercise>>((ref) {
  final query = ref.watch(exerciseLibraryQueryProvider);
  final tag = ref.watch(exerciseLibraryTagProvider);
  return ref.watch(trainingRepositoryProvider).fetchExerciseLibrary(query: query, tag: tag);
});

/// Tracks per-exercise completion while a session is in progress. Keyed by
/// session id so multiple sessions don't clash.
class SessionProgressNotifier extends StateNotifier<List<SessionExercise>> {
  SessionProgressNotifier(super.initial);

  void toggle(int index) {
    final updated = [...state];
    updated[index] = updated[index].copyWith(completed: !updated[index].completed);
    state = updated;
  }

  double get progress => state.isEmpty ? 0 : state.where((e) => e.completed).length / state.length;
}

final sessionProgressProvider =
    StateNotifierProvider.family<SessionProgressNotifier, List<SessionExercise>, String>((ref, sessionId) {
  final program = ref.watch(activeProgramProvider).valueOrNull;
  List<SessionExercise> exercises = [];
  if (program != null && program.upcomingSessions.isNotEmpty) {
    final match = program.upcomingSessions.where((s) => s.id == sessionId);
    final session = match.isNotEmpty ? match.first : program.upcomingSessions.first;
    exercises = session.exercises;
  }
  return SessionProgressNotifier(exercises);
});
