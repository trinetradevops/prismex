import '../models/reel.dart';
import '../models/account.dart';
import '../models/comment.dart';

/// Dummy Accounts
final dummyAccounts = [
  Account(id: "a1", username: "Pranayreddy", avatar: "assets/images/user1.png"),
  Account(id: "a2", username: "shiva_33333", avatar: "assets/images/user2.png"),
  Account(id: "a3", username: "david_anton", avatar: "assets/images/user3.png"),
  Account(id: "a4", username: "alice_kingd", avatar: "assets/images/user4.png"),
  Account(id: "a5", username: "max_4323444", avatar: "assets/images/user5.png"),
];

/// Dummy Comments
final dummyComments = [
  Comment(id: "c1", username: "john", text: "Nice reel!"),
  Comment(id: "c2", username: "emma", text: "Amazing 🔥"),
  Comment(id: "c3", username: "max", text: "Loved it ❤️"),
  Comment(id: "c4", username: "alice", text: "So cool!"),
  Comment(id: "c5", username: "david", text: "Perfect!"),
];

/// Load exactly 10 reels from assets/videos/
final dummyReels = List.generate(
  10,
  (i) => Reel(
    id: "r$i",
    videoPath: "assets/videos/reel$i.mp4", // 🔥 direct mapping (0–9)
    accountId: dummyAccounts[i % dummyAccounts.length].id,
    comments: [
      dummyComments[(i + 0) % dummyComments.length].text,
      dummyComments[(i + 1) % dummyComments.length].text,
      dummyComments[(i + 2) % dummyComments.length].text,
    ],
  ),
);
