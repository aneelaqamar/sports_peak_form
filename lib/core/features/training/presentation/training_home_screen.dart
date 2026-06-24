import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../storage/local_storage.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/section_header.dart';
import '../../../widgets/video_player_tile.dart';
import '../providers/training_providers.dart';
import 'session_player_screen.dart';
import 'exercise_library_screen.dart';

class TrainingHomeScreen extends ConsumerWidget {
  const TrainingHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final programAsync = ref.watch(activeProgramProvider);

    return SafeArea(
      child: RefreshIndicator(
        onRefresh: () async => ref.invalidate(activeProgramProvider),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                          'Good morning, ${LocalStorage.instance.name.isEmpty ? 'Athlete' : LocalStorage.instance.name}',
                          style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                              color: Colors.white)),
                      const SizedBox(height: 6),
                      const Text('Train smarter. Recover faster.',
                          style: TextStyle(color: AppColors.muted)),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.notifications_none_rounded,
                      color: AppColors.neonCyan),
                  onPressed: () {},
                ),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.surfaceElevated,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.neonCyan.withOpacity(0.2)),
              ),
              child: Row(
                children: const [
                  Icon(Icons.flash_on, color: AppColors.neonCyan, size: 18),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Quick 3–4 minute workout available — stay consistent with short training bursts.',
                      style: TextStyle(color: Colors.white, fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            programAsync.when(
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: 60),
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (e, st) => Text('Could not load your program: $e',
                  style: const TextStyle(color: AppColors.muted)),
              data: (program) {
                final todaySession = program.upcomingSessions.first;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceElevated,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withOpacity(0.6),
                              blurRadius: 12)
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(program.phase.toUpperCase(),
                                  style: const TextStyle(
                                      color: AppColors.neonCyan,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 12)),
                              const Icon(Icons.auto_graph,
                                  color: AppColors.neonCyan, size: 18),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(program.name,
                              style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white)),
                          const SizedBox(height: 12),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: program.weeklyCompletionRate,
                              minHeight: 8,
                              backgroundColor: AppColors.subtle,
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                  AppColors.neonGreen),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                              '${(program.weeklyCompletionRate * 100).round()}% of this week\'s plan complete',
                              style: const TextStyle(
                                  fontSize: 12, color: AppColors.muted)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    const SectionHeader(title: "Today's Session"),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                          color: AppColors.surfaceElevated,
                          borderRadius: BorderRadius.circular(14)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: const VideoPlayerTile(
                                  height: 140,
                                  assetPath:
                                      'https://storage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4')),
                          const SizedBox(height: 12),
                          Text(todaySession.title,
                              style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white)),
                          const SizedBox(height: 4),
                          Text(todaySession.focus,
                              style: const TextStyle(
                                  fontSize: 13, color: AppColors.muted)),
                          const SizedBox(height: 12),
                          Row(children: [
                            _MetaTag(
                                icon: Icons.timer_outlined,
                                label: '~${todaySession.estimatedMinutes} min'),
                            const SizedBox(width: 10),
                            _MetaTag(
                                icon: Icons.checklist_rtl,
                                label:
                                    '${todaySession.exercises.length} exercises'),
                          ]),
                          const SizedBox(height: 12),
                          Column(
                            children: todaySession.exercises.map((ex) {
                              final percent = ex.completed ? 1.0 : 0.0;
                              final minutes =
                                  (ex.exercise.durationSeconds / 60).ceil();
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(ex.exercise.name,
                                              style: const TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.w700)),
                                          const SizedBox(height: 6),
                                          Row(
                                            children: [
                                              Expanded(
                                                child: ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                  child:
                                                      LinearProgressIndicator(
                                                    value: percent,
                                                    minHeight: 8,
                                                    backgroundColor:
                                                        AppColors.subtle,
                                                    valueColor:
                                                        const AlwaysStoppedAnimation<
                                                                Color>(
                                                            AppColors.neonCyan),
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 10),
                                              Text(
                                                  '${(percent * 100).round()}%',
                                                  style: const TextStyle(
                                                      color: AppColors.muted,
                                                      fontSize: 12)),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 8),
                                      decoration: BoxDecoration(
                                          color: AppColors.surface,
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                      child: Row(children: [
                                        const Icon(Icons.timer,
                                            size: 14, color: AppColors.muted),
                                        const SizedBox(width: 6),
                                        Text('${minutes}m',
                                            style: const TextStyle(
                                                color: AppColors.muted,
                                                fontSize: 12)),
                                      ]),
                                    )
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                    builder: (_) => SessionPlayerScreen(
                                        session: todaySession)),
                              ),
                              icon: const Icon(Icons.play_arrow_rounded),
                              label: const Text('Start Session'),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    SectionHeader(
                      title: 'Upcoming',
                      actionLabel: 'View library',
                      onAction: () => Navigator.of(context).push(
                        MaterialPageRoute(
                            builder: (_) => const ExerciseLibraryScreen()),
                      ),
                    ),
                    ...program.upcomingSessions.skip(1).map(
                          (s) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: ListTile(
                              tileColor: AppColors.surface,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                                side: const BorderSide(color: AppColors.subtle),
                              ),
                              leading: CircleAvatar(
                                backgroundColor: AppColors.surfaceElevated,
                                child: const Icon(Icons.fitness_center,
                                    color: AppColors.neonCyan, size: 18),
                              ),
                              title: Text(s.title,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white)),
                              subtitle: Text(
                                  '${s.focus} · ${s.exercises.length} exercises',
                                  style:
                                      const TextStyle(color: AppColors.muted)),
                              trailing: Text(
                                '${s.date.day}/${s.date.month}',
                                style: const TextStyle(
                                    color: AppColors.muted, fontSize: 12),
                              ),
                            ),
                          ),
                        ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _MetaTag extends StatelessWidget {
  final IconData icon;
  final String label;
  const _MetaTag({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
          color: AppColors.lightGrey, borderRadius: BorderRadius.circular(10)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.slate),
          const SizedBox(width: 4),
          Text(label,
              style: const TextStyle(fontSize: 12, color: AppColors.slate)),
        ],
      ),
    );
  }
}
