import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/biometrics_repository.dart';
import '../models/biometric_reading.dart';

final biometricsRepositoryProvider = Provider<BiometricsRepository>((ref) => BiometricsRepository());

final biometricSnapshotProvider = FutureProvider<BiometricSnapshot>((ref) {
  return ref.watch(biometricsRepositoryProvider).fetchTodaySnapshot();
});
