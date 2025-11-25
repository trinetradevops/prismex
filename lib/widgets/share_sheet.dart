import 'package:flutter/material.dart';

class ShareSheet extends StatelessWidget {
  const ShareSheet({super.key});

  Widget _shareItem(IconData icon, String label) {
    return Column(
      children: [
        Container(
          height: 55,
          width: 55,
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5F5),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 26, color: Colors.black87),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 13, color: Colors.black87),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => Navigator.pop(context), // click outside → close sheet

      child: DraggableScrollableSheet(
        initialChildSize: 0.18,
        minChildSize: 0.18,
        maxChildSize: 0.18,
        builder: (context, scrollController) {
          return GestureDetector(
            onTap: () {}, // tap inside should NOT close

            child: Container(
              padding: const EdgeInsets.only(top: 10, left: 20, right: 20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 6),

                  // Drag handle
                  Container(
                    height: 6,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),

                  const SizedBox(height: 22),

                  // Share options row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _shareItem(Icons.upload_outlined, "Share invite"),
                      _shareItem(Icons.link, "Copy link"),
                      _shareItem(Icons.message_outlined, "Messages"),
                      _shareItem(Icons.email_outlined, "Email"),
                      _shareItem(Icons.send, "WhatsApp"),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
