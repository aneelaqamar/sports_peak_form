import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/tag_chip.dart';
import '../../../widgets/video_player_tile.dart';
import '../models/exercise.dart';

class ExerciseDetailScreen extends StatelessWidget {
  final Exercise exercise;
  const ExerciseDetailScreen({super.key, required this.exercise});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(exercise.name)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          VideoPlayerTile(height: 320, assetPath: exercise.videoAsset),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Text(exercise.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.navy)),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(color: AppColors.accentLight, borderRadius: BorderRadius.circular(20)),
                child: Text(exercise.difficulty, style: const TextStyle(color: AppColors.accent, fontSize: 12, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(exercise.category, style: const TextStyle(color: AppColors.slate)),
          const SizedBox(height: 14),
          Wrap(spacing: 8, runSpacing: 8, children: exercise.tags.map((t) => TagChip(label: t)).toList()),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.tips_and_updates_outlined, color: AppColors.accent),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Form cue', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.navy)),
                        const SizedBox(height: 4),
                        Text(exercise.formCue, style: const TextStyle(color: AppColors.slate)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
