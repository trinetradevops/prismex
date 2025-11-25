// lib/widgets/reel_header.dart
import 'package:flutter/material.dart';
import '../data/dummy_data.dart';

class ReelHeader extends StatefulWidget {
  final String accountId;

  const ReelHeader({super.key, required this.accountId});

  @override
  State<ReelHeader> createState() => _ReelHeaderState();
}

class _ReelHeaderState extends State<ReelHeader> {
  bool followed = false;

  @override
  Widget build(BuildContext context) {
    final user = dummyAccounts.firstWhere((acc) => acc.id == widget.accountId);

    return Row(
      children: [
        const CircleAvatar(radius: 22, backgroundColor: Colors.grey),

        const SizedBox(width: 10),

        Text(
          user.username,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),

        const SizedBox(width: 10),

        InkWell(
          onTap: () {
            setState(() {
              followed = !followed;
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: followed ? Colors.white : Colors.red,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              followed ? "Following" : "Follow",
              style: TextStyle(color: followed ? Colors.black : Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}
