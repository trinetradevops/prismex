import 'package:flutter/material.dart';
import 'package:prismex/widgets/share_sheet.dart';
import 'package:provider/provider.dart';

import '../controllers/reels_controller.dart';
import '../data/dummy_data.dart';
import '../widgets/reel_video_player.dart';
import '../widgets/right_actions_container.dart';
import '../widgets/bottom_user_bar.dart';
import '../widgets/caption_section.dart';
import '../widgets/top_bar.dart';
import '../widgets/comments_sheet.dart';
import '../widgets/saved_sheet.dart';

class ReelsPage extends StatefulWidget {
  const ReelsPage({super.key});

  @override
  State<ReelsPage> createState() => _ReelsPageState();
}

class _ReelsPageState extends State<ReelsPage> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();

    // Start far from zero for infinite scrolling (smooth up/down)
    _pageController = PageController(initialPage: 10000);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reelsCtl = Provider.of<ReelsController>(context, listen: true);

    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,

      body: PageView.builder(
        controller: _pageController,
        scrollDirection: Axis.vertical,

        // infinite — no itemCount
        itemBuilder: (context, index) {
          final reelIndex = index % dummyReels.length;
          final reel = dummyReels[reelIndex];
          final account = dummyAccounts[reelIndex % dummyAccounts.length];

          return Stack(
            children: [
              // video player
              ReelVideoPlayer(
                url: reel.videoPath,
                onDoubleTapLike: () => reelsCtl.setLike(reelIndex),
                onSingleTapToggleMute: () {},
              ),

              // top bar
              const TopBar(),

              // right actions (IMPORTANT: pass saved state and handle onSave async)
              Positioned(
                right: 16,
                bottom: 170,
                child: RightActionsContainer(
                  liked: reelsCtl.liked[reelIndex],
                  saved: reelsCtl.saved[reelIndex],
                  likes: 3274,
                  reposts: 879,
                  commentsCount: reel.comments.length,

                  onLike: () => reelsCtl.toggleLike(reelIndex),

                  onComment: () {
                    showModalBottomSheet(
                      context: context,
                      backgroundColor: Colors.transparent,
                      isScrollControlled: true,
                      builder: (_) => CommentsSheet(comments: reel.comments),
                    );
                  },

                  onShare: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (_) => const ShareSheet(),
                    );
                  },

                  onSave: () async {
                    // Toggle save state immediately (so icon updates instantly)
                    reelsCtl.toggleSave(reelIndex);

                    // Open saved sheet and wait for it to close
                    await showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder:
                          (_) => SavedSheet(saved: reelsCtl.saved[reelIndex]),
                    );

                    // After sheet closes, re-render so icon reflects controller state
                    if (mounted) setState(() {});
                  },
                ),
              ),

              // user + caption grouped (so they move together)
              Positioned(
                left: 16,
                right: 16,
                bottom: 40,
                child: AnimatedSize(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeInOut,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      BottomUserBar(
                        avatar: account.avatar,
                        username: account.username,
                        isFollowing: reelsCtl.following[reelIndex],
                        onFollow: () => reelsCtl.toggleFollow(reelIndex),
                      ),
                      const SizedBox(height: 10),
                      CaptionSection(
                        caption:
                            "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),

      bottomNavigationBar: Container(
        height: 65,
        color: Colors.white70,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            const Icon(Icons.home_outlined, size: 30),
            const Icon(Icons.calendar_today_outlined, size: 30),
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.play_arrow_rounded,
                color: Colors.white,
                size: 30,
              ),
            ),
            const Icon(Icons.shopping_bag_outlined, size: 30),
            CircleAvatar(
              radius: 18,
              backgroundImage: AssetImage(dummyAccounts[0].avatar),
            ),
          ],
        ),
      ),
    );
  }
}
