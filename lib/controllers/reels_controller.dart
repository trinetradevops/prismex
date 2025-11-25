import 'package:flutter/material.dart';
import '../data/dummy_data.dart';

class ReelsController extends ChangeNotifier {
  int currentIndex = 0;

  /// Track states (LIKE, SAVE, FOLLOW)
  List<bool> liked = List.filled(dummyReels.length, false);
  List<bool> saved = List.filled(dummyReels.length, false);
  List<bool> following = List.filled(dummyReels.length, false);

  /// Update current reel index
  void setIndex(int index) {
    currentIndex = index % dummyReels.length;
    notifyListeners();
  }

  // ---------------------------------------------------------
  // LIKE / UNLIKE
  // Instagram rules:
  //  - Double tap → ALWAYS LIKE (never unlike)
  //  - Like button → TOGGLE like/unlike
  // ---------------------------------------------------------

  /// Used for ❤️ button → normal toggle (like/unlike)
  void toggleLike(int index) {
    liked[index] = !liked[index];
    notifyListeners();
  }

  /// Used for DOUBLE TAP → always LIKE, never unlike
  void setLike(int index) {
    liked[index] = true;
    notifyListeners();
  }

  /// If you want to manually unlike from somewhere else
  void setUnlike(int index) {
    liked[index] = false;
    notifyListeners();
  }

  // ---------------------------------------------------------
  // SAVE
  // ---------------------------------------------------------
  void toggleSave(int index) {
    saved[index] = !saved[index];
    notifyListeners();
  }

  // ---------------------------------------------------------
  // FOLLOW / UNFOLLOW
  // ---------------------------------------------------------
  void toggleFollow(int index) {
    following[index] = !following[index];
    notifyListeners();
  }
}
