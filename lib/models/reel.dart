class Reel {
  final String id;
  final String videoPath; // <-- this MUST exist
  final String accountId;
  final List<String> comments;

  Reel({
    required this.id,
    required this.videoPath,
    required this.accountId,
    required this.comments,
  });
}
