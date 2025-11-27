import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:minimal_music_player/store/songs.dart';

class MusicPlayerProvider extends ChangeNotifier {
  MusicPlayerProvider() {
    listenToDuration();
  }

  var _currentTrackIndex = 0;
  var _isPlaying = false;

  bool get isPlaying => _isPlaying;
  int get currentTrackIndex => _currentTrackIndex;

  AudioPlayer audioPlayer = AudioPlayer();

  Duration currentDuration = Duration.zero;
  Duration totalDuration = Duration.zero;

  void listenToDuration() {
    audioPlayer.onDurationChanged.listen((duration) {
      totalDuration = duration;
      notifyListeners();
    });

    audioPlayer.onPositionChanged.listen((position) {
      currentDuration = position;
      notifyListeners();
    });
  }

  Future<void> play() async {
    try {
      await audioPlayer.play(AssetSource(songs[_currentTrackIndex].songPath));
      _isPlaying = true;
    } catch (e) {
      debugPrint('Error playing audio: $e');
      _isPlaying = false;
    }
    notifyListeners();
  }

  Future<void> pause() async {
    try {
      await audioPlayer.pause();
      _isPlaying = false;
    } catch (e) {
      debugPrint('Error pausing audio: $e');
    }
    notifyListeners();
  }

  Future<void> playOrPause() async {
    if (_isPlaying) {
      await pause();
    } else {
      await play();
    }
  }

  /// Set current track index. Optionally start playing immediately.

  Future<void> setTrack(int index, {bool playNow = false}) async {
    if (index < 0 || index >= songs.length) return;
    _currentTrackIndex = index;
    if (playNow) {
      await play();
    } else {
      notifyListeners();
    }
  }

  Future<void> seekToSeconds(int seconds) async {
    Duration newDuration = Duration(seconds: seconds);
    try {
      await audioPlayer.seek(newDuration);
    } catch (e) {
      debugPrint('Error seeking audio: $e');
    }
  }

  Future<void> playNext() async {
    if (_currentTrackIndex < songs.length - 1) {
      _currentTrackIndex++;
    } else {
      _currentTrackIndex = 0;
    }
    await play();
    notifyListeners();
  }

  Future<void> playPrevious() async {
    if (_currentTrackIndex > 0) {
      _currentTrackIndex--;
    } else {
      _currentTrackIndex = songs.length - 1;
    }
    await play();
    notifyListeners();
  }
}
