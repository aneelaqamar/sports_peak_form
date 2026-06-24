import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/injury_repository.dart';
import '../models/risk_score.dart';

final injuryRepositoryProvider = Provider<InjuryPreventionRepository>((ref) => InjuryPreventionRepository());

final riskScoreProvider = FutureProvider<RiskScore>((ref) {
  return ref.watch(injuryRepositoryProvider).fetchTodayRiskScore();
});
