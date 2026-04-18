import 'package:flutter/material.dart';
import '../data/services/audio_service.dart';

class PlayerProvider extends ChangeNotifier {
  bool _isPlaying = false;
  Duration _currentPosition = Duration.zero;
  Duration _totalDuration = Duration.zero;
  VoidCallback? _onAudioComplete;

  bool get isPlaying => _isPlaying;
  Duration get currentPosition => _currentPosition;
  Duration get totalDuration => _totalDuration;

  void play() {
    AudioService.resumeAudio();
    _isPlaying = true;
    notifyListeners();
  }

  void pause() {
    AudioService.pauseAudio();
    _isPlaying = false;
    notifyListeners();
  }

  void togglePlay() {
    if (_isPlaying) {
      pause();
    } else {
      play();
    }
  }

  void updatePosition(Duration position) {
    _currentPosition = position;
    notifyListeners();
  }

  void setTotalDuration(Duration duration) {
    _totalDuration = duration;
    notifyListeners();
  }

  void seekTo(Duration position) {
    _currentPosition = position;
    notifyListeners();
  }

  void reset() {
    _isPlaying = false;
    _currentPosition = Duration.zero;
    notifyListeners();
  }

  void setOnAudioComplete(VoidCallback callback) {
    _onAudioComplete = callback;
    AudioService.setOnAudioComplete(callback);
  }
}
