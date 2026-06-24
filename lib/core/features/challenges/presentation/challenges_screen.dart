import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// Fixed relative theme path to clean package import to stop path errors
import 'package:peak_form/core/theme/app_colors.dart';
import '../models/challenge.dart';
import '../providers/challenge_providers.dart';
import 'leaderboard_screen.dart';

class ChallengesScreen extends ConsumerWidget {
  const ChallengesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final challengesAsync = ref.watch(activeChallengesProvider);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
        children: [
          const Text('Challenges',
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.navy)),
          const Text('Compete, team up, and stay motivated together.',
              style: TextStyle(color: AppColors.slate)),
          const SizedBox(height: 20),
          challengesAsync.when(
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: 60),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, st) => Text('Could not load challenges: $e'),
            data: (challenges) => Column(
              children:
                  challenges.map((c) => _ChallengeCard(challenge: c)).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChallengeCard extends StatelessWidget {
  final Challenge challenge;
  const _ChallengeCard({required this.challenge});

  @override
  Widget build(BuildContext context) {
    final daysLeft = challenge.endDate.difference(DateTime.now()).inDays;
    final isTeam = challenge.type == ChallengeType.team;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Card(
        clipBehavior:
            Clip.antiAlias, // Keeps the image corners rounded inside the card
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(
                builder: (_) => LeaderboardScreen(challenge: challenge)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Top Image Section (Dynamically switches between your two squat assets)
              SizedBox(
                height: 140,
                width: double.infinity,
                child: Image.asset(
                  isTeam
                      ? 'assets/videos/images/exercise_squat2.jpg'
                      : 'assets/videos/images/exercise_squat.jpg',
                  fit: BoxFit.cover,
                ),
              ),

              // 2. Content Padding Section
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.accentLight,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            isTeam
                                ? Icons.groups_2_rounded
                                : Icons.person_rounded,
                            color: AppColors.accent,
                            size: 18,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                challenge.title,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.navy),
                              ),
                              Text(
                                isTeam ? 'Team challenge' : 'Solo challenge',
                                style: const TextStyle(
                                    fontSize: 11, color: AppColors.slate),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.lightGrey,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '$daysLeft days left',
                            style: const TextStyle(
                                fontSize: 11, color: AppColors.slate),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(
                      challenge.metric,
                      style:
                          const TextStyle(fontSize: 12, color: AppColors.slate),
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: challenge.progress,
                        minHeight: 8,
                        backgroundColor: AppColors.lightGrey,
                        color: AppColors.accent,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${(challenge.progress * 100).round()}% complete',
                          style: const TextStyle(
                              fontSize: 12, color: AppColors.slate),
                        ),
                        Text(
                          '${challenge.participantCount} participants',
                          style: const TextStyle(
                              fontSize: 12, color: AppColors.slate),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
