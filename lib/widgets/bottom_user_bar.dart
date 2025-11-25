import 'dart:math';

import 'package:flutter/material.dart';

class BottomUserBar extends StatelessWidget {
  final String avatar;
  final String username;
  final bool isFollowing;
  final VoidCallback onFollow;

  const BottomUserBar({
    super.key,
    required this.avatar,
    required this.username,
    required this.isFollowing,
    required this.onFollow,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // USER AVATAR
        CircleAvatar(radius: 16, backgroundImage: AssetImage(avatar)),

        const SizedBox(width: 12),

        // USERNAME
        Row(
          children: [
            Text(
              username,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        const SizedBox(width: 45),

        // FOLLOW / FOLLOWING BUTTON
        GestureDetector(
          onTap: onFollow,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 6),
            decoration: BoxDecoration(
              color:
                  isFollowing
                      ? Colors.white.withOpacity(0.15)
                      : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.white.withOpacity(0.9),
                width: 1.2,
              ),
            ),
            child: Row(
              children: [
                Text(
                  isFollowing ? "Following" : "Follow",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                if (isFollowing) ...[
                  const SizedBox(width: 6),
                  const Icon(Icons.check, color: Colors.white, size: 16),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
