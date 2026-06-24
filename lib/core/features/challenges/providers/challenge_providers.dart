import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/challenge_repository.dart';
import '../models/challenge.dart';

final challengeRepositoryProvider = Provider<ChallengeRepository>((ref) => ChallengeRepository());

final activeChallengesProvider = FutureProvider<List<Challenge>>((ref) {
  return ref.watch(challengeRepositoryProvider).fetchActiveChallenges();
});
