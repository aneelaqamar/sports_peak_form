import 'dart:math';
import '../models/biometric_reading.dart';

/// Mock data source standing in for the Health/Wearable integration layer
/// (Apple HealthKit / Google Health Connect / vendor SDKs) described in
/// Section 5.3 of the proposal.
class BiometricsRepository {
  Future<BiometricSnapshot> fetchTodaySnapshot() async {
    await Future.delayed(const Duration(milliseconds: 300));
    final rnd = Random(7);
    final now = DateTime.now();
    final history = List.generate(12, (i) {
      final t = now.subtract(Duration(hours: 11 - i));
      final base = 60 + rnd.nextInt(15);
      return BiometricPoint(t, base.toDouble());
    });

    return BiometricSnapshot(
      restingHeartRate: 52,
      currentHeartRate: 64,
      hrvMs: 68.4,
      sleepScore: 82,
      sleepHours: 7.4,
      caloriesBurned: 540,
      heartRateHistory: history,
      connectedDevice: 'Garmin Forerunner 265',
    );
  }
}
