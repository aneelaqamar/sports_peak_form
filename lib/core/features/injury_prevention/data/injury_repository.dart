import '../models/risk_score.dart';

/// Mock data source for the AI injury-prevention engine. In production
/// this calls the dedicated ML microservice described in Section 4 of the
/// proposal; here it returns a representative, realistic-looking result so
/// the UI can be fully designed and reviewed ahead of that integration.
class InjuryPreventionRepository {
  Future<RiskScore> fetchTodayRiskScore() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return const RiskScore(
      readinessScore: 78,
      level: RiskLevel.medium,
      trainingLoadIndex: 1.18,
      summary:
          'Your training load is 18% above your 7-day average and sleep was slightly below target. '
          'Readiness is good but keep an eye on hamstring loading today.',
      recommendations: [
        'Add 5 extra minutes of hip & hamstring mobility before today\'s session',
        'Cap sprint volume at 80% of planned max effort',
        'Prioritize 8+ hours of sleep tonight to support recovery',
      ],
    );
  }
}
