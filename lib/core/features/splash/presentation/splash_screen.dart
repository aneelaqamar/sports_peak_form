import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart';
import '../../../storage/local_storage.dart';
import '../../../theme/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late VideoPlayerController _controller;
  double _logoPulse = 1.0;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(
      Uri.parse(
          'https://storage.googleapis.com/gtv-videos-bucket/sample/ForBiggerMeltdowns.mp4'),
    )..initialize().then((_) {
        _controller.setVolume(0);
        _controller.play();
        setState(() {});
      });

    // Transition after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      if (LocalStorage.instance.hasCompletedOnboarding) {
        context.go('/home');
      } else {
        context.go('/login');
      }
    });

    // subtle pulsing animation
    Future.doWhile(() async {
      await Future.delayed(const Duration(milliseconds: 600));
      if (!mounted) return false;
      setState(() => _logoPulse = _logoPulse == 1.0 ? 1.06 : 1.0);
      return true;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        fit: StackFit.expand,
        children: [
          if (_controller.value.isInitialized)
            FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: _controller.value.size.width,
                height: _controller.value.size.height,
                child: VideoPlayer(_controller),
              ),
            ),
          Container(color: Colors.black.withOpacity(0.45)),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.neonCyan.withOpacity(0.06),
                    AppColors.neonGreen.withOpacity(0.04)
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 1.0, end: _logoPulse),
                  duration: const Duration(milliseconds: 550),
                  builder: (context, s, child) {
                    return Transform.scale(
                      scale: s,
                      child: Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                                color: AppColors.neonGreen.withOpacity(0.18),
                                blurRadius: 40,
                                spreadRadius: 4),
                            BoxShadow(
                                color: AppColors.neonCyan.withOpacity(0.08),
                                blurRadius: 24,
                                spreadRadius: 2),
                          ],
                          gradient: LinearGradient(colors: [
                            AppColors.neonCyan.withOpacity(0.18),
                            AppColors.neonGreen.withOpacity(0.12)
                          ]),
                        ),
                        child: const Icon(Icons.sports_handball,
                            size: 84, color: Colors.white),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 18),
                const Text(
                  'PEAK FORM',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 42,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 4,
                  ),
                ),
                const SizedBox(height: 8),
                const Text('AI-powered training • Cinematic UI',
                    style: TextStyle(color: AppColors.muted)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
