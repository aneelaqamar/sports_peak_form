import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mental_coach_repository.dart';
import '../models/mood_checkin.dart';

final mentalCoachRepositoryProvider = Provider<MentalCoachRepository>((ref) => MentalCoachRepository());

final guidedSessionsProvider = FutureProvider<List<GuidedSession>>((ref) {
  return ref.watch(mentalCoachRepositoryProvider).fetchSessions();
});

final recentCheckInsProvider = FutureProvider<List<MoodCheckIn>>((ref) {
  return ref.watch(mentalCoachRepositoryProvider).fetchRecentCheckIns();
});

/// Today's in-progress check-in selection (mood/stress), held locally
/// until submitted.
class CheckInDraft {
  final int mood;
  final int stress;
  const CheckInDraft({this.mood = 3, this.stress = 3});

  CheckInDraft copyWith({int? mood, int? stress}) => CheckInDraft(mood: mood ?? this.mood, stress: stress ?? this.stress);
}

class CheckInDraftNotifier extends StateNotifier<CheckInDraft> {
  CheckInDraftNotifier() : super(const CheckInDraft());
  void setMood(int v) => state = state.copyWith(mood: v);
  void setStress(int v) => state = state.copyWith(stress: v);
}

final checkInDraftProvider = StateNotifierProvider<CheckInDraftNotifier, CheckInDraft>((ref) => CheckInDraftNotifier());
