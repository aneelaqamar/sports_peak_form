import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../theme/app_colors.dart';
import '../models/training_program.dart';
import '../providers/training_providers.dart';

class SessionPlayerScreen extends ConsumerWidget {
  final TrainingSession session;
  const SessionPlayerScreen({super.key, required this.session});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exercises = ref.watch(sessionProgressProvider(session.id));
    final notifier = ref.read(sessionProgressProvider(session.id).notifier);
    final progress = notifier.progress;
    final allDone = exercises.isNotEmpty && exercises.every((e) => e.completed);

    return Scaffold(
      appBar: AppBar(title: Text(session.title)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(session.focus, style: const TextStyle(color: AppColors.slate)),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: AppColors.lightGrey,
                    color: AppColors.green,
                  ),
                ),
                const SizedBox(height: 4),
                Text('${(progress * 100).round()}% complete', style: const TextStyle(fontSize: 12, color: AppColors.slate)),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: exercises.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final se = exercises[index];
                return Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    leading: Checkbox(
                      value: se.completed,
                      activeColor: AppColors.green,
                      onChanged: (_) => notifier.toggle(index),
                    ),
                    title: Text(
                      se.exercise.name,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        decoration: se.completed ? TextDecoration.lineThrough : null,
                        color: se.completed ? AppColors.slate : AppColors.navy,
                      ),
                    ),
                    subtitle: Text('${se.sets} sets × ${se.reps} reps  ·  ${se.exercise.formCue}'),
                    isThreeLine: true,
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: allDone
                    ? () {
                        Navigator.of(context).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Session complete — nice work! Logged to your progress.')),
                        );
                      }
                    : null,
                icon: const Icon(Icons.check_circle_outline),
                label: const Text('Finish Session'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
