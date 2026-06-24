import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/tag_chip.dart';
import '../../../widgets/video_player_tile.dart';
import '../providers/gallery_providers.dart';
import 'package:image_picker/image_picker.dart';

/// Upload flow for the social gallery (Section 6.1 of the proposal).
///
/// In this frontend-only build, video capture/selection is represented by
/// a placeholder tile — wire up `image_picker` / `camera` to grab a real
/// file once the upload pipeline (compression + resumable upload to
/// storage) is in place.
class UploadPostScreen extends ConsumerStatefulWidget {
  const UploadPostScreen({super.key});

  @override
  ConsumerState<UploadPostScreen> createState() => _UploadPostScreenState();
}

class _UploadPostScreenState extends ConsumerState<UploadPostScreen> {
  final _captionController = TextEditingController();
  final _availableTags = const ['leg day', 'HIIT', 'sprint', 'recovery', 'mobility', 'plyometric', 'technique', 'team challenge'];
  final _categories = const ['Speed', 'Strength', 'Conditioning', 'Recovery', 'Mobility'];
  final Set<String> _selectedTags = {};
  String _category = 'Speed';
  String? _videoPath;
  bool _submitting = false;

  @override
  void dispose() {
    _captionController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_videoPath == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Attach a training clip before posting.')));
      return;
    }
    if (_captionController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Add a short caption for your post.')));
      return;
    }
    setState(() => _submitting = true);
    final createPost = ref.read(createPostProvider);
    await createPost(caption: _captionController.text.trim(), tags: _selectedTags.toList(), category: _category);
    if (!mounted) return;
    setState(() => _submitting = false);
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Posted! Your clip will appear after a quick automated safety check.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Post')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          GestureDetector(
            onTap: () async {
              // Try camera first, fallback to gallery if unsupported (like some desktop emulators)
              final picker = ImagePicker();
              XFile? file;
              try {
                file = await picker.pickVideo(source: ImageSource.camera);
              } catch (e) {
                file = await picker.pickVideo(source: ImageSource.gallery);
              }
              if (file != null) {
                setState(() => _videoPath = file!.path);
              }
            },
            child: _videoPath != null
                ? VideoPlayerTile(height: 200, assetPath: _videoPath!)
                : Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.midGrey, style: BorderStyle.solid),
                    ),
                    child: const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.add_a_photo_outlined, size: 32, color: AppColors.accent),
                          SizedBox(height: 8),
                          Text('Tap to record or select a training clip', style: TextStyle(color: AppColors.slate)),
                        ],
                      ),
                    ),
                  ),
          ),
          const SizedBox(height: 20),
          const Text('Caption', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.navy)),
          const SizedBox(height: 8),
          TextField(
            controller: _captionController,
            maxLines: 3,
            decoration: const InputDecoration(hintText: 'Tell the community about this session...'),
          ),
          const SizedBox(height: 20),
          const Text('Category', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.navy)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _categories
                .map((c) => TagChip(label: c, selected: _category == c, onTap: () => setState(() => _category = c)))
                .toList(),
          ),
          const SizedBox(height: 20),
          const Text('Tags', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.navy)),
          const SizedBox(height: 4),
          const Text('Help others discover your post.', style: TextStyle(fontSize: 12, color: AppColors.slate)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _availableTags
                .map((t) => TagChip(
                      label: t,
                      selected: _selectedTags.contains(t),
                      onTap: () => setState(() {
                        _selectedTags.contains(t) ? _selectedTags.remove(t) : _selectedTags.add(t);
                      }),
                    ))
                .toList(),
          ),
          const SizedBox(height: 28),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _submitting ? null : _submit,
              icon: _submitting
                  ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : const Icon(Icons.upload_rounded),
              label: Text(_submitting ? 'Posting...' : 'Share with Community'),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Posts pass through automated content moderation before appearing publicly.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 11, color: AppColors.slate),
          ),
        ],
      ),
    );
  }
}
