import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/tag_chip.dart';
import '../../../widgets/media_placeholder.dart';
import '../providers/training_providers.dart';
import 'exercise_detail_screen.dart';

class ExerciseLibraryScreen extends ConsumerWidget {
  const ExerciseLibraryScreen({super.key});

  static const tags = ['All', 'leg day', 'HIIT', 'strength', 'recovery', 'mobility', 'power'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exercisesAsync = ref.watch(exerciseLibraryProvider);
    final selectedTag = ref.watch(exerciseLibraryTagProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Exercise Library')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search exercises...',
                prefixIcon: Icon(Icons.search, color: AppColors.slate),
              ),
              onChanged: (v) => ref.read(exerciseLibraryQueryProvider.notifier).state = v,
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: tags.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, i) => TagChip(
                label: tags[i],
                selected: selectedTag == tags[i],
                onTap: () => ref.read(exerciseLibraryTagProvider.notifier).state = tags[i],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: exercisesAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, st) => Center(child: Text('Error: $e')),
              data: (exercises) {
                if (exercises.isEmpty) {
                  return const Center(child: Text('No exercises match your filters.'));
                }
                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  itemCount: exercises.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, i) {
                    final ex = exercises[i];
                    return Card(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => ExerciseDetailScreen(exercise: ex)),
                        ),
                        child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(
                              width: 90,
                              height: 70,
                              child: MediaPlaceholder(height: 70, icon: Icons.play_circle_outline),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(ex.name, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.navy)),
                                  const SizedBox(height: 2),
                                  Text('${ex.category} · ${ex.difficulty}', style: const TextStyle(fontSize: 12, color: AppColors.slate)),
                                  const SizedBox(height: 6),
                                  Wrap(
                                    spacing: 6,
                                    runSpacing: 6,
                                    children: ex.tags.map((t) => TagChip(label: t)).toList(),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
