import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class ReelVideoPlayer extends StatefulWidget {
  final String url;
  final VoidCallback onDoubleTapLike;
  final VoidCallback onSingleTapToggleMute;

  const ReelVideoPlayer({
    super.key,
    required this.url,
    required this.onDoubleTapLike,
    required this.onSingleTapToggleMute,
  });

  @override
  State<ReelVideoPlayer> createState() => _ReelVideoPlayerState();
}

class _ReelVideoPlayerState extends State<ReelVideoPlayer>
    with SingleTickerProviderStateMixin {
  late VideoPlayerController _controller;

  bool isMuted = false;

  // ❤️ Animation variables
  bool showHeart = false;
  late AnimationController heartController;
  late Animation<double> heartScale;

  @override
  void initState() {
    super.initState();

    // Video Player setup
    _controller = VideoPlayerController.asset(widget.url)
      ..initialize().then((_) {
        _controller.setLooping(true);
        _controller.play();
        setState(() {});
      });

    // Heart animation setup
    heartController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    heartScale = Tween<double>(
      begin: 0.5,
      end: 1.5,
    ).chain(CurveTween(curve: Curves.easeOutBack)).animate(heartController);
  }

  @override
  void dispose() {
    _controller.dispose();
    heartController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant ReelVideoPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.url != widget.url) {
      _controller.pause();
      _controller.dispose();

      _controller = VideoPlayerController.asset(widget.url)
        ..initialize().then((_) {
          _controller.setLooping(true);
          _controller.play();
          setState(() {});
        });
    }
  }

  void triggerHeartAnimation() {
    setState(() => showHeart = true);
    heartController.forward(from: 0);

    Future.delayed(const Duration(milliseconds: 700), () {
      if (mounted) {
        setState(() => showHeart = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_controller.value.isInitialized) {
      return const Center(child: CircularProgressIndicator());
    }

    return GestureDetector(
      behavior: HitTestBehavior.opaque,

      // DOUBLE TAP LIKE + ANIMATION
      onDoubleTap: () {
        widget.onDoubleTapLike();
        triggerHeartAnimation();
      },

      // SINGLE TAP MUTE/UNMUTE
      onTap: () {
        widget.onSingleTapToggleMute();
        isMuted = !isMuted;
        _controller.setVolume(isMuted ? 0 : 1);
      },

      // LONG PRESS → PAUSE
      onLongPress: () => _controller.pause(),

      // RELEASE → PLAY
      onLongPressUp: () => _controller.play(),

      child: Stack(
        alignment: Alignment.center,
        children: [
          // VIDEO
          SizedBox.expand(
            child: FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: _controller.value.size.width,
                height: _controller.value.size.height,
                child: VideoPlayer(_controller),
              ),
            ),
          ),

          // ❤️ HEART ANIMATION
          if (showHeart)
            ScaleTransition(
              scale: heartScale,
              child: Opacity(
                opacity: 0.9,
                child: const Icon(
                  Icons.favorite,
                  color: Colors.white,
                  size: 120,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
