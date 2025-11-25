import 'package:flutter/material.dart';

class CaptionSection extends StatefulWidget {
  final String caption;

  const CaptionSection({super.key, required this.caption});

  @override
  State<CaptionSection> createState() => _CaptionSectionState();
}

class _CaptionSectionState extends State<CaptionSection> {
  bool expanded = false;

  @override
  Widget build(BuildContext context) {
    final text = widget.caption;
    final longText = text.length > 120;

    return GestureDetector(
      onTap: () {
        if (longText) {
          setState(() => expanded = !expanded);
        }
      },
      child: AnimatedCrossFade(
        firstChild: Text(
          longText ? text.substring(0, 120) + "... Read more" : text,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: Colors.white, fontSize: 14, height: 1.3),
        ),
        secondChild: Text(
          text,
          style: TextStyle(color: Colors.white, fontSize: 14, height: 1.3),
        ),
        crossFadeState:
            expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
        duration: Duration(milliseconds: 200),
      ),
    );
  }
}
