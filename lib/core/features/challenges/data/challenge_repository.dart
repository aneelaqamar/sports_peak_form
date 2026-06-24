import '../models/challenge.dart';
import '../../../storage/local_storage.dart';

class ChallengeRepository {
  Future<List<Challenge>> fetchActiveChallenges() async {
    await Future.delayed(const Duration(milliseconds: 250));
    final now = DateTime.now();
    return [
      Challenge(
        id: 'ch_001',
        title: '30-Day Consistency Streak',
        metric: 'Sessions completed',
        type: ChallengeType.solo,
        endDate: now.add(const Duration(days: 12)),
        progress: 0.6,
        participantCount: 482,
        leaderboard: [
          const LeaderboardEntry(name: 'Sam T.', initials: 'ST', score: 50, isMe: false),
          LeaderboardEntry(name: LocalStorage.instance.name.isEmpty ? 'You' : LocalStorage.instance.name, initials: LocalStorage.instance.name.isEmpty ? 'Y' : LocalStorage.instance.name[0].toUpperCase(), score: 41.5, isMe: true),
          const LeaderboardEntry(name: 'Priya N.', initials: 'PN', score: 38, isMe: false),
        ],
      ),
      Challenge(
        id: 'ch_002',
        title: 'Hamstring Heroes — Mobility Challenge',
        metric: 'Mobility minutes (team total)',
        type: ChallengeType.team,
        endDate: now.add(const Duration(days: 5)),
        progress: 0.42,
        participantCount: 6,
        leaderboard: const [
          LeaderboardEntry(name: 'Hamstring Heroes', initials: 'HH', score: 340, isTeam: true, isMe: true),
          LeaderboardEntry(name: 'Sprint Squad', initials: 'SS', score: 298, isTeam: true),
          LeaderboardEntry(name: 'Power Pack', initials: 'PP', score: 255, isTeam: true),
        ],
      ),
      Challenge(
        id: 'ch_003',
        title: 'Summer Distance Cup',
        metric: 'Total km logged',
        type: ChallengeType.solo,
        endDate: now.add(const Duration(days: 20)),
        progress: 0.31,
        participantCount: 901,
        leaderboard: const [
          LeaderboardEntry(name: 'Priya N.', initials: 'PN', score: 64.2),
          LeaderboardEntry(name: 'Marcus T.', initials: 'MT', score: 58.7),
          LeaderboardEntry(name: 'Amara K.', initials: 'AK', score: 41.5, isMe: true),
        ],
      ),
    ];
  }
}
