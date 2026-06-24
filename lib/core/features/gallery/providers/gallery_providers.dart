import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/gallery_repository.dart';
import '../models/gallery_post.dart';

final galleryRepositoryProvider = Provider<GalleryRepository>((ref) => GalleryRepository());

final galleryTagFilterProvider = StateProvider<String>((ref) => 'All');

final galleryFeedProvider = FutureProvider<List<GalleryPost>>((ref) {
  final tag = ref.watch(galleryTagFilterProvider);
  return ref.watch(galleryRepositoryProvider).fetchFeed(tag: tag);
});

final spotlightedPostsProvider = FutureProvider<List<GalleryPost>>((ref) {
  return ref.watch(galleryRepositoryProvider).fetchSpotlighted();
});

final togglePostLikeProvider = Provider((ref) {
  return (String postId) async {
    await ref.read(galleryRepositoryProvider).toggleLike(postId);
    ref.invalidate(galleryFeedProvider);
    ref.invalidate(spotlightedPostsProvider);
  };
});

final addCommentProvider = Provider((ref) {
  return (String postId, String text) async {
    await ref.read(galleryRepositoryProvider).addComment(postId, text);
    ref.invalidate(galleryFeedProvider);
  };
});

final createPostProvider = Provider((ref) {
  return ({required String caption, required List<String> tags, required String category}) async {
    await ref.read(galleryRepositoryProvider).createPost(caption: caption, tags: tags, category: category);
    ref.invalidate(galleryFeedProvider);
  };
});
