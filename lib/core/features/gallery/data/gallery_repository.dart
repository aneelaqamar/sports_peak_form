import '../models/gallery_post.dart';
import '../../../storage/local_storage.dart';

/// Mock data source for the Gallery & Social Service (Section 6). Backs the
/// feed, spotlight rail, tagging/category filters, and comment threads.
/// Swap for real upload/feed/comment API calls once the backend is ready —
/// the moderation step (auto pre-screening + report/block) would also hook
/// in here before a post/comment is accepted.
class GalleryRepository {
  static final List<GalleryPost> _posts = [
    GalleryPost(
      id: 'post_001',
      videoAsset:
          'https://storage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4',
      authorName: 'Coach Daniels',
      authorInitials: 'CD',
      authorIsCoach: true,
      caption:
          'Great acceleration mechanics from this week\'s sprint group — watch the arm drive!',
      tags: const ['sprint', 'technique', 'google'],
      category: 'Speed',
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
      likeCount: 142,
      likedByMe: false,
      isSpotlighted: true,
      comments: [
        Comment(
            id: 'c1',
            authorName: 'Jordan P.',
            text: 'Love the cadence here 🔥',
            createdAt: DateTime.now().subtract(const Duration(hours: 2))),
      ],
    ),
    GalleryPost(
      id: 'post_002',
      videoAsset:
          'https://storage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4',
      authorName: 'Marcus T.',
      authorInitials: 'MT',
      authorIsCoach: false,
      caption: 'Leg day done ✅ box jumps felt explosive today',
      tags: const ['leg day', 'plyometric', 'google'],
      category: 'Strength',
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
      likeCount: 58,
      likedByMe: true,
      comments: [],
    ),
    GalleryPost(
      id: 'post_003',
      videoAsset:
          'https://storage.googleapis.com/gtv-videos-bucket/sample/ForBiggerMeltdowns.mp4',
      authorName: 'Priya N.',
      authorInitials: 'PN',
      authorIsCoach: false,
      caption:
          'Team Hamstring Heroes — week 2 progress video for the mobility challenge 💪',
      tags: const ['HIIT', 'team challenge', 'google'],
      category: 'Conditioning',
      createdAt: DateTime.now().subtract(const Duration(hours: 10)),
      likeCount: 91,
      likedByMe: false,
      challengeId: 'ch_002',
      comments: [
        Comment(
            id: 'c2',
            authorName: LocalStorage.instance.name.isEmpty
                ? 'You'
                : LocalStorage.instance.name,
            text: 'Crushing it, team!',
            createdAt: DateTime.now().subtract(const Duration(hours: 9))),
        Comment(
            id: 'c3',
            authorName: 'Coach Daniels',
            text: 'Great consistency this week.',
            createdAt: DateTime.now().subtract(const Duration(hours: 8))),
      ],
    ),
    GalleryPost(
      id: 'post_004',
      videoAsset:
          'https://storage.googleapis.com/gtv-videos-bucket/sample/TearsOfSteel.mp4',
      authorName: LocalStorage.instance.name.isEmpty
          ? 'You'
          : LocalStorage.instance.name,
      authorInitials: LocalStorage.instance.name.isEmpty
          ? 'Y'
          : LocalStorage.instance.name[0].toUpperCase(),
      authorIsCoach: false,
      caption: 'Recovery flow after yesterday\'s heavy squat session',
      tags: const ['recovery', 'mobility', 'google'],
      category: 'Recovery',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      likeCount: 34,
      likedByMe: false,
      comments: const [],
    ),
  ];

  Future<List<GalleryPost>> fetchFeed({String? tag}) async {
    await Future.delayed(const Duration(milliseconds: 250));
    if (tag == null || tag == 'All') return List.unmodifiable(_posts);
    return _posts.where((p) => p.tags.contains(tag)).toList();
  }

  Future<List<GalleryPost>> fetchSpotlighted() async {
    await Future.delayed(const Duration(milliseconds: 150));
    return _posts.where((p) => p.isSpotlighted).toList();
  }

  Future<GalleryPost> toggleLike(String postId) async {
    final index = _posts.indexWhere((p) => p.id == postId);
    final post = _posts[index];
    final updated = post.copyWith(
      likedByMe: !post.likedByMe,
      likeCount: post.likedByMe ? post.likeCount - 1 : post.likeCount + 1,
    );
    _posts[index] = updated;
    return updated;
  }

  Future<GalleryPost> addComment(String postId, String text) async {
    final index = _posts.indexWhere((p) => p.id == postId);
    final post = _posts[index];
    final comment = Comment(
      id: 'c_${DateTime.now().millisecondsSinceEpoch}',
      authorName: 'You',
      text: text,
      createdAt: DateTime.now(),
    );
    final updated = post.copyWith(comments: [...post.comments, comment]);
    _posts[index] = updated;
    return updated;
  }

  Future<GalleryPost> createPost({
    required String caption,
    required List<String> tags,
    required String category,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final post = GalleryPost(
      id: 'post_${DateTime.now().millisecondsSinceEpoch}',
      videoAsset:
          'https://storage.googleapis.com/gtv-videos-bucket/sample/Sintel.mp4',
      authorName: 'You',
      authorInitials: 'YO',
      authorIsCoach: false,
      caption: caption,
      tags: tags,
      category: category,
      createdAt: DateTime.now(),
      likeCount: 0,
      likedByMe: false,
      comments: const [],
    );
    _posts.insert(0, post);
    return post;
  }
}
