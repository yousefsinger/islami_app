import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
class RecitersProvider extends ChangeNotifier {
  String? currentPlayingUrl;
  bool isPlaying = false;
  bool isMuted = false;

  final AudioPlayer player = AudioPlayer();

  Future<void> play(String url) async {
    if (currentPlayingUrl == url) {
      if (isPlaying) {
        await player.pause();
        isPlaying = false;
      } else {
        await player.resume();
        isPlaying = true;
      }
    } else {
      await player.stop();
      currentPlayingUrl = url;
      await player.play(UrlSource(url));
      isPlaying = true;
      isMuted = false;
    }
    notifyListeners();
  }

  Future<void> stop() async {
    await player.stop();
    currentPlayingUrl = null;
    isPlaying = false;
    isMuted = false;
    notifyListeners();
  }

  Future<void> toggleMute() async {
    if (!isPlaying) return;

    if (isMuted) {
      await player.resume();
    } else {
      await player.pause();
    }

    isMuted = !isMuted;
    notifyListeners();
  }
}

