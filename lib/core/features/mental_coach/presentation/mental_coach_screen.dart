import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/section_header.dart';
import '../providers/mental_coach_providers.dart';

class MentalCoachScreen extends ConsumerWidget {
  const MentalCoachScreen({super.key});

  static const moodEmojis = ['😞', '😕', '😐', '🙂', '😄'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(checkInDraftProvider);
    final notifier = ref.read(checkInDraftProvider.notifier);
    final sessionsAsync = ref.watch(guidedSessionsProvider);
    final checkInsAsync = ref.watch(recentCheckInsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Mental Performance Coach')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('How are you feeling today?', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.navy)),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(5, (i) {
                      final selected = draft.mood == i + 1;
                      return GestureDetector(
                        onTap: () => notifier.setMood(i + 1),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: selected ? AppColors.accentLight : Colors.transparent,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Text(moodEmojis[i], style: const TextStyle(fontSize: 26)),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 18),
                  const Text('Stress level', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.navy)),
                  Slider(
                    value: draft.stress.toDouble(),
                    min: 1,
                    max: 5,
                    divisions: 4,
                    activeColor: AppColors.accent,
                    label: '${draft.stress}',
                    onChanged: (v) => notifier.setStress(v.round()),
                  ),
                  const SizedBox(height: 6),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Check-in saved. Thanks for sharing how you feel today.')),
                      ),
                      child: const Text('Save Check-in'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          const SectionHeader(title: 'Guided Sessions'),
          sessionsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, st) => Text('Error: $e'),
            data: (sessions) => Column(
              children: sessions
                  .map(
                    (s) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Card(
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                          leading: CircleAvatar(
                            backgroundColor: AppColors.accentLight,
                            child: Icon(_iconFor(s.category), color: AppColors.accent),
                          ),
                          title: Text(s.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                          subtitle: Text('${s.category} · ${s.durationMinutes} min'),
                          trailing: const Icon(Icons.play_circle_fill, color: AppColors.accent),
                          onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Playing "${s.title}" (audio playback not wired up in this preview).')),
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 24),
          const SectionHeader(title: 'Recent Check-ins'),
          checkInsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, st) => Text('Error: $e'),
            data: (checkIns) => Column(
              children: checkIns.reversed
                  .map(
                    (c) => ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Text(moodEmojis[c.mood - 1], style: const TextStyle(fontSize: 22)),
                      title: Text('${c.date.month}/${c.date.day} · Stress ${c.stressLevel}/5'),
                      subtitle: c.note != null ? Text(c.note!) : null,
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  IconData _iconFor(String category) {
    switch (category) {
      case 'Focus':
        return Icons.center_focus_strong;
      case 'Breathing':
        return Icons.air;
      case 'Visualization':
        return Icons.visibility_outlined;
      default:
        return Icons.self_improvement;
    }
  }
}
