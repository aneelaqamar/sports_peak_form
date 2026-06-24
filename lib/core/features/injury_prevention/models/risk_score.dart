enum RiskLevel { low, medium, high }

/// Daily readiness/injury-risk output from the AI injury-prevention engine
/// (Section 5.2 of the proposal). In this frontend-only build the score is
/// produced by a simple local mock calculation; swap for the real ML
/// service response once the backend is wired up.
class RiskScore {
  final double readinessScore; // 0-100, higher = more ready to train hard
  final RiskLevel level;
  final String summary;
  final List<String> recommendations;
  final double trainingLoadIndex; // relative load vs. 7-day average

  const RiskScore({
    required this.readinessScore,
    required this.level,
    required this.summary,
    required this.recommendations,
    required this.trainingLoadIndex,
  });
}
