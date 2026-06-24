import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';
import '../models/challenge.dart';

class LeaderboardScreen extends StatelessWidget {
  final Challenge challenge;
  const LeaderboardScreen({super.key, required this.challenge});

  Widget _medalForRank(int rank) {
    if (rank == 1)
      return Icon(Icons.emoji_events, color: AppColors.medalGold, size: 22);
    if (rank == 2)
      return Icon(Icons.emoji_events, color: AppColors.medalSilver, size: 20);
    if (rank == 3)
      return Icon(Icons.emoji_events, color: AppColors.medalBronze, size: 18);
    return Text('#$rank',
        style:
            const TextStyle(color: Colors.white, fontWeight: FontWeight.w800));
  }

  @override
  Widget build(BuildContext context) {
    final sorted = [...challenge.leaderboard]
      ..sort((a, b) => b.score.compareTo(a.score));

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(challenge.title),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        padding: const EdgeInsets.fromLTRB(16, 80, 16, 24),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
              colors: [Color(0xFF031018), Color(0xFF071426)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter),
        ),
        child: ListView.separated(
          itemCount: sorted.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, i) {
            final entry = sorted[i];
            final rank = i + 1;
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              decoration: BoxDecoration(
                gradient: AppColors.gradientNeon,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.6),
                      blurRadius: 12,
                      offset: const Offset(0, 6))
                ],
              ),
              child: Row(
                children: [
                  SizedBox(
                      width: 44, child: Center(child: _medalForRank(rank))),
                  const SizedBox(width: 10),
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: AppColors.surface,
                    child: Text(entry.initials,
                        style: const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                  entry.name + (entry.isMe ? '  (You)' : ''),
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 15)),
                            ),
                            const SizedBox(width: 6),
                            if (entry.isMe)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                    color: AppColors.surface,
                                    borderRadius: BorderRadius.circular(12)),
                                child: const Text('You',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700)),
                              )
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Expanded(
                              child: LinearProgressIndicator(
                                value: (entry.score % 100) / 100,
                                minHeight: 6,
                                backgroundColor: AppColors.subtle,
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                    AppColors.neonGreen),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              entry.score % 1 == 0
                                  ? entry.score.toStringAsFixed(0)
                                  : entry.score.toStringAsFixed(1),
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 16),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
