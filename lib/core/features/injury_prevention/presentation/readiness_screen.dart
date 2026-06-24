import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/section_header.dart';
import '../../../widgets/stat_pill.dart';
import '../../biometrics/providers/biometrics_providers.dart';
import '../../mental_coach/presentation/mental_coach_screen.dart';
import '../models/risk_score.dart';
import '../providers/injury_providers.dart';

class ReadinessScreen extends ConsumerWidget {
  const ReadinessScreen({super.key});

  Color _riskColor(RiskLevel level) {
    switch (level) {
      case RiskLevel.low:
        return AppColors.riskLow;
      case RiskLevel.medium:
        return AppColors.riskMedium;
      case RiskLevel.high:
        return AppColors.riskHigh;
    }
  }

  String _riskLabel(RiskLevel level) {
    switch (level) {
      case RiskLevel.low:
        return 'Low Risk';
      case RiskLevel.medium:
        return 'Moderate Risk';
      case RiskLevel.high:
        return 'High Risk';
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final riskAsync = ref.watch(riskScoreProvider);
    final bioAsync = ref.watch(biometricSnapshotProvider);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
        children: [
          const Text('Readiness & Recovery', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.navy)),
          const Text('AI-driven injury prevention, powered by your biometrics.', style: TextStyle(color: AppColors.slate)),
          const SizedBox(height: 20),

          riskAsync.when(
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, st) => Text('Could not load readiness score: $e'),
            data: (risk) {
              final color = _riskColor(risk.level);
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          SizedBox(
                            width: 72,
                            height: 72,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                CircularProgressIndicator(
                                  value: risk.readinessScore / 100,
                                  strokeWidth: 7,
                                  backgroundColor: AppColors.lightGrey,
                                  color: color,
                                ),
                                Text('${risk.readinessScore.round()}',
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.navy)),
                              ],
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(20)),
                                  child: Text(_riskLabel(risk.level), style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
                                ),
                                const SizedBox(height: 6),
                                Text('Training load index: ${risk.trainingLoadIndex.toStringAsFixed(2)}x avg',
                                    style: const TextStyle(fontSize: 12, color: AppColors.slate)),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Text(risk.summary, style: const TextStyle(color: AppColors.slate, height: 1.4)),
                      const SizedBox(height: 12),
                      const Text('Today\'s recommendations', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.navy)),
                      const SizedBox(height: 6),
                      ...risk.recommendations.map(
                        (r) => Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.check_circle, size: 16, color: AppColors.green),
                              const SizedBox(width: 8),
                              Expanded(child: Text(r, style: const TextStyle(color: AppColors.slate, fontSize: 13))),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 24),
          const SectionHeader(title: 'Live Biometrics'),
          bioAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, st) => Text('Could not load biometrics: $e'),
            data: (snap) {
              return Column(
                children: [
                  Row(
                    children: [
                      Expanded(child: StatPill(icon: Icons.favorite, value: '${snap.currentHeartRate} bpm', label: 'Heart rate', color: AppColors.red)),
                      const SizedBox(width: 10),
                      Expanded(child: StatPill(icon: Icons.bedtime_outlined, value: '${snap.sleepHours}h', label: 'Sleep · score ${snap.sleepScore.round()}', color: AppColors.accent)),
                      const SizedBox(width: 10),
                      Expanded(child: StatPill(icon: Icons.bolt, value: '${snap.hrvMs.toStringAsFixed(0)} ms', label: 'HRV', color: AppColors.green)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Heart Rate — Last 12h', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.navy)),
                              Row(
                                children: [
                                  const Icon(Icons.watch, size: 14, color: AppColors.slate),
                                  const SizedBox(width: 4),
                                  Text(snap.connectedDevice, style: const TextStyle(fontSize: 11, color: AppColors.slate)),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            height: 140,
                            child: LineChart(
                              LineChartData(
                                gridData: const FlGridData(show: false),
                                titlesData: const FlTitlesData(show: false),
                                borderData: FlBorderData(show: false),
                                lineBarsData: [
                                  LineChartBarData(
                                    spots: [
                                      for (int i = 0; i < snap.heartRateHistory.length; i++)
                                        FlSpot(i.toDouble(), snap.heartRateHistory[i].value),
                                    ],
                                    isCurved: true,
                                    color: AppColors.accent,
                                    barWidth: 3,
                                    dotData: const FlDotData(show: false),
                                    belowBarData: BarAreaData(show: true, color: AppColors.accentLight),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 24),
          const SectionHeader(title: 'Mental Resilience'),
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: const CircleAvatar(backgroundColor: AppColors.accentLight, child: Icon(Icons.self_improvement, color: AppColors.accent)),
              title: const Text('Mental Performance Coach', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('Daily check-in & guided focus session'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const MentalCoachScreen())),
            ),
          ),
        ],
      ),
    );
  }
}
