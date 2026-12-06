import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_many/core/router/app_routes.dart';
import 'package:mini_many/core/theme/app_colors.dart';
import 'package:mini_many/core/theme/app_text_styles.dart';
import 'package:mini_many/generated/l10n.dart';
import 'package:video_player/video_player.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final VideoPlayerController _controller;
  bool _isVideoInitialized = false;
  bool _hasVideoError = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(
      'assets/videos/onboarding_video.mp4',
    );
    _initializeVideo();
  }

  Future<void> _initializeVideo() async {
    try {
      await _controller.initialize();
      if (!mounted) return;

      await _controller.setVolume(0);
      if (!mounted) return;

      await _controller.setLooping(true);
      if (!mounted) return;

      await _controller.play();
      if (!mounted) return;

      setState(() => _isVideoInitialized = true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _hasVideoError = true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          if (_isVideoInitialized)
            _buildVideoBackground()
          else if (_hasVideoError)
            const Positioned.fill(child: ColoredBox(color: AppColors.darkGreen))
          else
            const Center(child: CircularProgressIndicator()),

          Positioned.fill(
            child: ColoredBox(color: Colors.black.withValues(alpha: 0.4)),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 40.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(),
                  Text(
                    S.of(context).welcomeTitle,
                    style: AppTextStyles.heading1.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    S.of(context).hospitalityTagline,
                    style: AppTextStyles.heading2.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    S.of(context).onboardingDescription,
                    style: AppTextStyles.title.copyWith(color: Colors.white),
                  ),

                  const Spacer(flex: 3),
                  ElevatedButton(
                    onPressed: () {
                      context.go(AppRoutes.home);
                    },
                    child: Text(S.of(context).getStarted),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoBackground() {
    return SizedBox.expand(
      child: FittedBox(
        fit: BoxFit.cover,
        child: SizedBox(
          width: _controller.value.size.width,
          height: _controller.value.size.height,
          child: VideoPlayer(_controller),
        ),
      ),
    );
  }
}
