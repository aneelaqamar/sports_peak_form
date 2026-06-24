import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/tag_chip.dart';
import '../providers/gallery_providers.dart';
import '../widgets/coach_spotlight_rail.dart';
import '../widgets/post_card.dart';
import 'upload_post_screen.dart';

class GalleryFeedScreen extends ConsumerWidget {
  const GalleryFeedScreen({super.key});

  static const tags = [
    'All',
    'leg day',
    'HIIT',
    'sprint',
    'recovery',
    'mobility',
    'plyometric',
    'team challenge',
    'technique'
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final feedAsync = ref.watch(galleryFeedProvider);
    final selectedTag = ref.watch(galleryTagFilterProvider);

    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.background,
        floatingActionButton: FloatingActionButton.extended(
          backgroundColor: AppColors.neonCyan,
          icon: const Icon(Icons.add),
          label: const Text('Post'),
          onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const UploadPostScreen())),
        ),
        body: RefreshIndicator(
          onRefresh: () async => ref.invalidate(galleryFeedProvider),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Community',
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                  IconButton(
                      icon: const Icon(Icons.search, color: AppColors.neonCyan),
                      onPressed: () {}),
                ],
              ),
              const Text('Share your training, get inspired by others.',
                  style: TextStyle(color: AppColors.muted)),
              const SizedBox(height: 16),
              const CoachSpotlightRail(),
              SizedBox(
                height: 38,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: tags.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, i) => TagChip(
                    label: tags[i],
                    selected: selectedTag == tags[i],
                    onTap: () => ref
                        .read(galleryTagFilterProvider.notifier)
                        .state = tags[i],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              feedAsync.when(
                loading: () => const Padding(
                  padding: EdgeInsets.symmetric(vertical: 60),
                  child: Center(child: CircularProgressIndicator()),
                ),
                error: (e, st) => Text('Could not load the feed: $e'),
                data: (posts) {
                  if (posts.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 60),
                      child: Center(
                          child: Text(
                              'No posts with this tag yet — be the first to share!')),
                    );
                  }
                  return Column(
                      children: posts.map((p) => PostCard(post: p)).toList());
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
