// lib/widgets/reel_actions.dart
import 'package:flutter/material.dart';

class ReelActions extends StatefulWidget {
  final List<String> comments;
  final bool liked;
  final VoidCallback onLike;

  const ReelActions({
    super.key,
    required this.comments,
    required this.liked,
    required this.onLike,
  });

  @override
  State<ReelActions> createState() => _ReelActionsState();
}

class _ReelActionsState extends State<ReelActions> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // LIKE BUTTON
        GestureDetector(
          onTap: widget.onLike,
          child: Icon(
            widget.liked ? Icons.favorite : Icons.favorite_border,
            color: widget.liked ? Colors.red : Colors.white,
            size: 38,
          ),
        ),
        const SizedBox(height: 12),

        // COMMENTS
        GestureDetector(
          onTap: () {
            showModalBottomSheet(
              context: context,
              builder:
                  (_) => ListView(
                    padding: const EdgeInsets.all(20),
                    children: widget.comments.map((c) => Text(c)).toList(),
                  ),
            );
          },
          child: const Icon(Icons.comment, size: 38, color: Colors.white),
        ),

        const SizedBox(height: 12),

        const Icon(Icons.share, size: 38, color: Colors.white),
      ],
    );
  }
}
