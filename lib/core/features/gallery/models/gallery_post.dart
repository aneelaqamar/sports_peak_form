class Comment {
  final String id;
  final String authorName;
  final String text;
  final DateTime createdAt;

  const Comment({required this.id, required this.authorName, required this.text, required this.createdAt});
}

/// A community training video post (Section 6 of the proposal).
class GalleryPost {
  final String id;
  final String authorName;
  final String authorInitials;
  final bool authorIsCoach;
  final String caption;
  final List<String> tags;
  final String category;
  final DateTime createdAt;
  final int likeCount;
  final bool likedByMe;
  final List<Comment> comments;
  final bool isSpotlighted;
  final String? challengeId; // set if this post belongs to a team challenge
  final String videoAsset;

  const GalleryPost({
    required this.id,
    required this.authorName,
    required this.authorInitials,
    required this.authorIsCoach,
    required this.caption,
    required this.tags,
    required this.category,
    required this.createdAt,
    required this.likeCount,
    required this.likedByMe,
    required this.comments,
    required this.videoAsset,
    this.isSpotlighted = false,
    this.challengeId,
  });

  GalleryPost copyWith({int? likeCount, bool? likedByMe, List<Comment>? comments}) => GalleryPost(
        id: id,
        authorName: authorName,
        authorInitials: authorInitials,
        authorIsCoach: authorIsCoach,
        caption: caption,
        tags: tags,
        category: category,
        createdAt: createdAt,
        likeCount: likeCount ?? this.likeCount,
        likedByMe: likedByMe ?? this.likedByMe,
        comments: comments ?? this.comments,
        videoAsset: videoAsset,
        isSpotlighted: isSpotlighted,
        challengeId: challengeId,
      );
}
