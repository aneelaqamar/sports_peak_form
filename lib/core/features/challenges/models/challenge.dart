class TeamMember {
  final String name;
  final String initials;
  const TeamMember(this.name, this.initials);
}

class Team {
  final String id;
  final String name;
  final List<TeamMember> members;
  const Team({required this.id, required this.name, required this.members});
}

enum ChallengeType { solo, team }

/// A gamified challenge — individual or team-based (Section 5.4 of the
/// proposal). Collaboration challenges (Section 6.5) are represented with
/// [type] = [ChallengeType.team] and link back to gallery posts via
/// `GalleryPost.challengeId`.
class Challenge {
  final String id;
  final String title;
  final String metric; // e.g. "Total distance", "Sessions completed"
  final ChallengeType type;
  final DateTime endDate;
  final double progress; // 0.0 - 1.0
  final int participantCount;
  final List<LeaderboardEntry> leaderboard;

  const Challenge({
    required this.id,
    required this.title,
    required this.metric,
    required this.type,
    required this.endDate,
    required this.progress,
    required this.participantCount,
    required this.leaderboard,
  });
}

class LeaderboardEntry {
  final String name;
  final String initials;
  final double score;
  final bool isMe;
  final bool isTeam;

  const LeaderboardEntry({
    required this.name,
    required this.initials,
    required this.score,
    this.isMe = false,
    this.isTeam = false,
  });
}
