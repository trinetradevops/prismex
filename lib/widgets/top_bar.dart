import 'package:flutter/material.dart';

class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 40,
      left: 16,
      right: 16,

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          // BACK BUTTON
          Icon(Icons.arrow_back, color: Colors.white, size: 30),

          // THREE DOT MENU
          Icon(Icons.more_vert, color: Colors.white, size: 30),
        ],
      ),
    );
  }
}
