import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/tag_chip.dart';
import '../../../widgets/video_player_tile.dart';
import '../providers/gallery_providers.dart';

class PostDetailScreen extends ConsumerStatefulWidget {
  final String postId;
  const PostDetailScreen({super.key, required this.postId});

  @override
  ConsumerState<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends ConsumerState<PostDetailScreen> {
  final _commentController = TextEditingController();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final feedAsync = ref.watch(galleryFeedProvider);
    final toggleLike = ref.watch(togglePostLikeProvider);
    final addComment = ref.watch(addCommentProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Post')),
      body: feedAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Error: $e')),
        data: (posts) {
          final post = posts.where((p) => p.id == widget.postId).isNotEmpty
              ? posts.firstWhere((p) => p.id == widget.postId)
              : null;
          if (post == null) return const Center(child: Text('Post not found.'));

          return Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: post.authorIsCoach ? AppColors.navy : AppColors.accentLight,
                          child: Text(post.authorInitials,
                              style: TextStyle(color: post.authorIsCoach ? Colors.white : AppColors.accent, fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(post.authorName, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.navy)),
                            Text(post.category, style: const TextStyle(fontSize: 12, color: AppColors.slate)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    VideoPlayerTile(height: 220, assetPath: post.videoAsset),
                    const SizedBox(height: 12),
                    Text(post.caption, style: const TextStyle(color: AppColors.slate, fontSize: 14)),
                    const SizedBox(height: 8),
                    Wrap(spacing: 6, runSpacing: 6, children: post.tags.map((t) => TagChip(label: t)).toList()),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        InkWell(
                          onTap: () => toggleLike(post.id),
                          child: Row(
                            children: [
                              Icon(post.likedByMe ? Icons.favorite : Icons.favorite_border,
                                  color: post.likedByMe ? AppColors.red : AppColors.slate),
                              const SizedBox(width: 4),
                              Text('${post.likeCount} likes', style: const TextStyle(color: AppColors.slate)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 28),
                    Text('Comments (${post.comments.length})', style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.navy)),
                    const SizedBox(height: 10),
                    if (post.comments.isEmpty)
                      const Text('No comments yet — start the conversation.', style: TextStyle(color: AppColors.slate)),
                    ...post.comments.map(
                      (c) => Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 14,
                              backgroundColor: AppColors.lightGrey,
                              child: Text(c.authorName.substring(0, 1), style: const TextStyle(fontSize: 11, color: AppColors.navy)),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(c.authorName, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: AppColors.navy)),
                                  Text(c.text, style: const TextStyle(fontSize: 13, color: AppColors.slate)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _commentController,
                          decoration: const InputDecoration(hintText: 'Add a comment...'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton.filled(
                        style: IconButton.styleFrom(backgroundColor: AppColors.accent),
                        icon: const Icon(Icons.send, color: Colors.white, size: 18),
                        onPressed: () {
                          final text = _commentController.text.trim();
                          if (text.isEmpty) return;
                          addComment(post.id, text);
                          _commentController.clear();
                          FocusScope.of(context).unfocus();
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
