import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/tag_chip.dart';
import '../../../widgets/video_player_tile.dart';
import '../models/gallery_post.dart';
import '../providers/gallery_providers.dart';
import '../presentation/post_detail_screen.dart';

class PostCard extends ConsumerWidget {
  final GalleryPost post;
  const PostCard({super.key, required this.post});

  String _timeAgo(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inHours < 1) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final toggleLike = ref.watch(togglePostLikeProvider);

    return Card(
      color: AppColors.surface,
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: post.authorIsCoach
                      ? AppColors.surfaceElevated
                      : AppColors.surface,
                  child: Text(
                    post.authorInitials,
                    style: TextStyle(
                      color: post.authorIsCoach
                          ? Colors.white
                          : AppColors.neonCyan,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(post.authorName,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white)),
                          if (post.authorIsCoach) ...[
                            const SizedBox(width: 6),
                            const Icon(Icons.verified,
                                size: 14, color: AppColors.neonCyan),
                          ],
                        ],
                      ),
                      Text('${post.category} · ${_timeAgo(post.createdAt)}',
                          style: const TextStyle(
                              fontSize: 11, color: AppColors.muted)),
                    ],
                  ),
                ),
                if (post.challengeId != null)
                  const Icon(Icons.groups_2_outlined,
                      color: AppColors.accent, size: 18),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child:
                    VideoPlayerTile(height: 200, assetPath: post.videoAsset)),
            const SizedBox(height: 10),
            Text(post.caption, style: const TextStyle(color: AppColors.muted)),
            const SizedBox(height: 8),
            Wrap(
                spacing: 6,
                runSpacing: 6,
                children: post.tags.map((t) => TagChip(label: t)).toList()),
            const SizedBox(height: 10),
            Row(
              children: [
                InkWell(
                  onTap: () => toggleLike(post.id),
                  child: Row(
                    children: [
                      Icon(
                          post.likedByMe
                              ? Icons.favorite
                              : Icons.favorite_border,
                          size: 20,
                          color:
                              post.likedByMe ? AppColors.red : AppColors.slate),
                      const SizedBox(width: 4),
                      Text('${post.likeCount}',
                          style: const TextStyle(
                              color: AppColors.slate, fontSize: 13)),
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                InkWell(
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => PostDetailScreen(postId: post.id))),
                  child: Row(
                    children: [
                      const Icon(Icons.mode_comment_outlined,
                          size: 18, color: AppColors.slate),
                      const SizedBox(width: 4),
                      Text('${post.comments.length}',
                          style: const TextStyle(
                              color: AppColors.slate, fontSize: 13)),
                    ],
                  ),
                ),
                const Spacer(),
                const Icon(Icons.share_outlined,
                    size: 18, color: AppColors.slate),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
