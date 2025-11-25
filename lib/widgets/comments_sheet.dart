import 'package:flutter/material.dart';
import '../data/dummy_data.dart';

class CommentsSheet extends StatefulWidget {
  final List<String> comments;

  const CommentsSheet({super.key, required this.comments});

  @override
  State<CommentsSheet> createState() => _CommentsSheetState();
}

class _CommentsSheetState extends State<CommentsSheet> {
  late List<String> commentTexts;
  late List<bool> liked;
  late List<int> likeCounts;

  // replies for each comment
  late List<List<String>> replies;

  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  double currentSize = 0.60;
  int? replyTargetIndex; // which comment we are replying to

  @override
  void initState() {
    super.initState();

    commentTexts = List.from(widget.comments);
    liked = List.generate(commentTexts.length, (_) => false);
    likeCounts = List.generate(commentTexts.length, (_) => 127);

    // empty reply list for each comment
    replies = List.generate(commentTexts.length, (_) => []);
  }

  void addCommentOrReply(String text) {
    if (text.trim().isEmpty) return;

    setState(() {
      if (replyTargetIndex == null) {
        /// Add normal comment (TOP)
        commentTexts.insert(0, text);
        liked.insert(0, false);
        likeCounts.insert(0, 0);
        replies.insert(0, []);
      } else {
        /// Add reply under that specific comment
        replies[replyTargetIndex!].add(text);
      }
    });

    replyTargetIndex = null;
    _controller.clear();
    _focusNode.unfocus();
  }

  void _onReplyTap(int index) {
    setState(() {
      replyTargetIndex = index;
      currentSize = 0.90;
    });

    // Delay focus request to ensure the widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => Navigator.pop(context),

      child: DraggableScrollableSheet(
        initialChildSize: currentSize,
        minChildSize: 0.40,
        maxChildSize: 0.95,
        builder: (context, scrollController) {
          return GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),

            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                bottom: (bottomInset > 0 ? bottomInset : 16),
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
              ),

              child: Column(
                children: [
                  const SizedBox(height: 12),
                  Center(
                    child: Container(
                      height: 6,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),
                  const Text(
                    "Comments",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  // LIST OF COMMENTS
                  Expanded(
                    child: ListView.builder(
                      controller: scrollController,
                      itemCount: commentTexts.length,
                      itemBuilder: (context, index) {
                        final account =
                            dummyAccounts[index % dummyAccounts.length];

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // MAIN COMMENT ROW
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CircleAvatar(
                                    radius: 18,
                                    backgroundImage: AssetImage(account.avatar),
                                  ),

                                  const SizedBox(width: 10),

                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          account.username,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 14,
                                          ),
                                        ),

                                        const SizedBox(height: 6),

                                        Container(
                                          child: Text(
                                            commentTexts[index],
                                            style: const TextStyle(
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),

                                        const SizedBox(height: 6),

                                        // Reply button
                                        GestureDetector(
                                          onTap: () => _onReplyTap(index),
                                          child: const Text(
                                            "Reply",
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(width: 8),

                                  Column(
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            liked[index] = !liked[index];
                                            likeCounts[index] +=
                                                liked[index] ? 1 : -1;
                                          });
                                        },
                                        child: Icon(
                                          liked[index]
                                              ? Icons.favorite
                                              : Icons.favorite_border,
                                          color:
                                              liked[index]
                                                  ? Colors.red
                                                  : Colors.black,
                                          size: 22,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        likeCounts[index].toString(),
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            // ===========================
                            // REPLIES FOR THIS COMMENT (RIGHT SIDE)
                            // ===========================
                            Padding(
                              padding: const EdgeInsets.only(left: 150.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: List.generate(
                                  replies[index].length,
                                  (r) => Padding(
                                    padding: const EdgeInsets.only(bottom: 8.0),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // Small avatar for reply
                                        CircleAvatar(
                                          radius: 14,
                                          backgroundImage: AssetImage(
                                            dummyAccounts[0].avatar,
                                          ),
                                        ),
                                        const SizedBox(width: 8),

                                        // Reply content
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(height: 4),
                                              Text(
                                                dummyAccounts[0].username,
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 12,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Container(
                                                child: Text(
                                                  replies[index][r],
                                                  style: const TextStyle(
                                                    fontSize: 13,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),

                  // TYPE COMMENT / REPLY FIELD
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              currentSize = 0.90;
                              replyTargetIndex = null;
                            });
                            _focusNode.requestFocus();
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            height: 45,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(22),
                            ),
                            child: TextField(
                              controller: _controller,
                              focusNode: _focusNode,
                              onTap: () {
                                setState(() {
                                  currentSize = 0.90;
                                  replyTargetIndex = null;
                                });
                              },
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText:
                                    replyTargetIndex == null
                                        ? "Add a comment..."
                                        : "Replying...",
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      GestureDetector(
                        onTap: () => addCommentOrReply(_controller.text),
                        child: const Icon(
                          Icons.send,
                          size: 26,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
