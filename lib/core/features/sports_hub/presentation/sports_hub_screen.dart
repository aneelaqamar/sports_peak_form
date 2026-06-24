import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/section_header.dart';
import '../../../widgets/video_player_tile.dart';

class SportsHubScreen extends StatelessWidget {
  const SportsHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sports Hub'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
        children: [
          const SectionHeader(title: 'Live Coverage'),
          Container(
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.midGrey),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const VideoPlayerTile(
                  height: 200,
                  assetPath: 'https://storage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(color: AppColors.red, borderRadius: BorderRadius.circular(4)),
                                child: const Text('LIVE', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                              ),
                              const SizedBox(width: 8),
                              const Text('Global Finals 2026', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                            ],
                          ),
                          const SizedBox(height: 4),
                          const Text('1.2M viewers · English Commentary', style: TextStyle(color: AppColors.slate, fontSize: 12)),
                        ],
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(backgroundColor: AppColors.accent, foregroundColor: Colors.white),
                        child: const Text('Watch'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          const SectionHeader(title: 'Real-Time Alerts & Scores'),
          SizedBox(
            height: 100,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                _ScoreCard(teamA: 'Eagles', teamB: 'Falcons', scoreA: '24', scoreB: '21', time: 'Q4 02:15'),
                SizedBox(width: 12),
                _ScoreCard(teamA: 'Tigers', teamB: 'Lions', scoreA: '14', scoreB: '14', time: 'Half'),
                SizedBox(width: 12),
                _ScoreCard(teamA: 'Bears', teamB: 'Wolves', scoreA: '7', scoreB: '10', time: 'Q2 11:30'),
              ],
            ),
          ),
          const SizedBox(height: 28),
          const Row(
            children: [
              Expanded(
                child: _HubFeatureCard(
                  title: 'Fantasy Leagues',
                  icon: Icons.bar_chart,
                  color: Colors.deepPurple,
                  subtitle: 'Manage your roster',
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: _HubFeatureCard(
                  title: 'Community Chat',
                  icon: Icons.forum_outlined,
                  color: Colors.teal,
                  subtitle: 'Join live discussions',
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          const SectionHeader(title: 'Latest News'),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Container(width: 60, height: 60, color: AppColors.accentLight, child: const Icon(Icons.article, color: AppColors.accent)),
            ),
            title: const Text('New season schedule announced', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('Find out when your team plays next.'),
          ),
        ],
      ),
    );
  }
}

class _ScoreCard extends StatelessWidget {
  final String teamA, teamB, scoreA, scoreB, time;
  const _ScoreCard({required this.teamA, required this.teamB, required this.scoreA, required this.scoreB, required this.time});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.midGrey),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(time, style: const TextStyle(color: AppColors.red, fontSize: 11, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text(teamA, style: const TextStyle(fontWeight: FontWeight.w600)), Text(scoreA, style: const TextStyle(fontWeight: FontWeight.bold))],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text(teamB, style: const TextStyle(fontWeight: FontWeight.w600)), Text(scoreB, style: const TextStyle(fontWeight: FontWeight.bold))],
          ),
        ],
      ),
    );
  }
}

class _HubFeatureCard extends StatelessWidget {
  final String title, subtitle;
  final IconData icon;
  final Color color;

  const _HubFeatureCard({required this.title, required this.subtitle, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 12),
          Text(title, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 4),
          Text(subtitle, style: TextStyle(color: color.withOpacity(0.8), fontSize: 11)),
        ],
      ),
    );
  }
}
