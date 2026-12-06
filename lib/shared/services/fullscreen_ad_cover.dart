import 'package:flutter/foundation.dart';

/// True while an app-open or interstitial ad is on screen.
/// The app freezes its layout for that time so the page behind the ad
/// does not jump when the system bars hide.
class FullscreenAdCover extends ChangeNotifier {
  FullscreenAdCover._();

  static final FullscreenAdCover instance = FullscreenAdCover._();

  int _depth = 0;

  bool get showing => _depth > 0;

  void hold() {
    _depth++;
    if (_depth == 1) notifyListeners();
  }

  void release() {
    if (_depth == 0) return;
    _depth--;
    if (_depth == 0) notifyListeners();
  }
}
