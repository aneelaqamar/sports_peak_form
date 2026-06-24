/// A single time-series biometric data point from a connected wearable.
class BiometricPoint {
  final DateTime time;
  final double value;
  const BiometricPoint(this.time, this.value);
}

/// Aggregated biometric snapshot for the dashboard (today's readings plus
/// a short history series for trend charts).
class BiometricSnapshot {
  final int restingHeartRate;
  final int currentHeartRate;
  final double hrvMs;
  final double sleepScore; // 0-100
  final double sleepHours;
  final int caloriesBurned;
  final List<BiometricPoint> heartRateHistory;
  final String connectedDevice;

  const BiometricSnapshot({
    required this.restingHeartRate,
    required this.currentHeartRate,
    required this.hrvMs,
    required this.sleepScore,
    required this.sleepHours,
    required this.caloriesBurned,
    required this.heartRateHistory,
    required this.connectedDevice,
  });
}
