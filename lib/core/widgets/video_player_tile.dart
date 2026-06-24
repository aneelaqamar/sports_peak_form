import 'dart:io';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../theme/app_colors.dart';
import 'media_placeholder.dart';

/// Plays a bundled local video asset (training clips, gallery posts).
///
/// Starts paused on the first frame with a play button overlay so feed
/// screens with several clips don't try to decode/play many videos at
/// once. Tapping toggles play/pause; the mute button toggles audio
/// (clips are muted by default since they autoplay-on-tap inline).
class VideoPlayerTile extends StatefulWidget {
  final String assetPath;
  final double height;
  final BorderRadius? borderRadius;
  final bool loop;

  const VideoPlayerTile({
    super.key,
    required this.assetPath,
    this.height = 200,
    this.borderRadius,
    this.loop = true,
  });

  @override
  State<VideoPlayerTile> createState() => _VideoPlayerTileState();
}

class _VideoPlayerTileState extends State<VideoPlayerTile> {
  late final VideoPlayerController _controller;
  bool _initialized = false;
  bool _failed = false;
  bool _muted = true;
  bool _showControls = true;

  @override
  void initState() {
    super.initState();
    if (widget.assetPath.startsWith('http')) {
      _controller = VideoPlayerController.networkUrl(Uri.parse(widget.assetPath));
    } else if (widget.assetPath.startsWith('/')) {
      // It's a local absolute path (e.g. from ImagePicker)
      _controller = VideoPlayerController.file(File(widget.assetPath));
    } else if (widget.assetPath.startsWith('file://')) {
      _controller = VideoPlayerController.networkUrl(Uri.parse(widget.assetPath));
    } else if (widget.assetPath.contains(':\\') || widget.assetPath.contains(':/')) {
      // Windows absolute path support just in case
      _controller = VideoPlayerController.file(File(widget.assetPath));
    } else {
      _controller = VideoPlayerController.asset(widget.assetPath);
    }
    
    _controller
      ..setLooping(widget.loop)
      ..setVolume(0)
      ..initialize().then((_) {
        if (!mounted) return;
        setState(() => _initialized = true);
      }).catchError((_) {
        if (!mounted) return;
        setState(() => _failed = true);
      });
    _controller.addListener(_onTick);
  }

  void _onTick() {
    if (!mounted) return;
    // Keep the play/pause icon in sync with actual playback state.
    setState(() {});
  }

  @override
  void dispose() {
    _controller.removeListener(_onTick);
    _controller.dispose();
    super.dispose();
  }

  void _togglePlay() {
    if (_controller.value.isPlaying) {
      _controller.pause();
      setState(() => _showControls = true);
    } else {
      _controller.play();
      setState(() => _showControls = false);
    }
  }

  void _toggleMute() {
    setState(() {
      _muted = !_muted;
      _controller.setVolume(_muted ? 0 : 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    final radius = widget.borderRadius ?? BorderRadius.circular(16);

    if (_failed) {
      return MediaPlaceholder(height: widget.height, borderRadius: radius);
    }

    if (!_initialized) {
      return ClipRRect(
        borderRadius: radius,
        child: Container(
          height: widget.height,
          color: AppColors.navy,
          alignment: Alignment.center,
          child: const SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white70),
          ),
        ),
      );
    }

    return ClipRRect(
      borderRadius: radius,
      child: GestureDetector(
        onTap: _togglePlay,
        child: SizedBox(
          height: widget.height,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              FittedBox(
                fit: BoxFit.cover,
                child: SizedBox(
                  width: _controller.value.size.width,
                  height: _controller.value.size.height,
                  child: VideoPlayer(_controller),
                ),
              ),
              if (_showControls)
                Container(
                  color: Colors.black26,
                  alignment: Alignment.center,
                  child: Icon(
                    _controller.value.isPlaying ? Icons.pause_circle_filled : Icons.play_circle_fill,
                    color: Colors.white,
                    size: 46,
                  ),
                ),
              Positioned(
                right: 8,
                bottom: 8,
                child: GestureDetector(
                  onTap: _toggleMute,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(color: Colors.black45, shape: BoxShape.circle),
                    child: Icon(_muted ? Icons.volume_off : Icons.volume_up, color: Colors.white, size: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
