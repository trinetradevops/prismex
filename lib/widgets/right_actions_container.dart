import 'package:flutter/material.dart';

class RightActionsContainer extends StatelessWidget {
  final bool liked;
  final bool saved;
  final int likes;
  final int reposts;
  final int commentsCount;

  final VoidCallback onLike;
  final VoidCallback onComment;
  final VoidCallback onShare;
  final VoidCallback onSave;

  const RightActionsContainer({
    super.key,
    required this.liked,
    required this.saved,
    required this.likes,
    required this.reposts,
    required this.commentsCount,
    required this.onLike,
    required this.onComment,
    required this.onShare,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30,

      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // LIKE
          GestureDetector(
            onTap: onLike,
            child: Icon(
              liked ? Icons.favorite : Icons.favorite_border,
              color: liked ? Colors.red : Colors.white,
              size: 32,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '324',
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
          const SizedBox(height: 20),

          // REPOST
          GestureDetector(
            onTap: onShare,
            child: const Icon(Icons.loop, color: Colors.white, size: 32),
          ),
          const SizedBox(height: 6),
          Text(
            '$reposts',
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
          const SizedBox(height: 20),

          // COMMENT
          GestureDetector(
            onTap: onComment,
            child: const Icon(
              Icons.comment_outlined,
              color: Colors.white,
              size: 32,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '$commentsCount',
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
          const SizedBox(height: 20),

          // SHARE (send)
          GestureDetector(
            onTap: onShare,
            child: Transform.rotate(
              angle: -0.8, // approx -45 degrees in radians
              child: const Icon(Icons.send, color: Colors.white, size: 32),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '100',
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
          const SizedBox(height: 20),

          // SAVE (bookmark) — shows filled icon when saved
          GestureDetector(
            onTap: onSave,
            child: Icon(
              saved ? Icons.bookmark : Icons.bookmark_border,
              color: Colors.white,
              size: 32,
            ),
          ),
        ],
      ),
    );
  }
}
