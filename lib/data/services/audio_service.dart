import 'package:flutter/foundation.dart';
import 'package:audioplayers/audioplayers.dart';

class AudioService {
  static final AudioPlayer _player = AudioPlayer();
  static bool _isPlaying = false;
  static VoidCallback? _onAudioComplete;

  static void init() {
    AudioLogger.logLevel = AudioLogLevel.info;

    AudioPlayer.global.setAudioContext(
      AudioContext(
        android: const AudioContextAndroid(
          contentType: AndroidContentType.music,
          usageType: AndroidUsageType.media,
          audioFocus: AndroidAudioFocus.gain,
        ),
        iOS: AudioContextIOS(
          category: AVAudioSessionCategory.playback,
          options: {AVAudioSessionOptions.mixWithOthers},
        ),
      ),
    );
  }

  static Future<void> playAudio(String url) async {
    try {
      debugPrint('Playing audio: $url');
      await _player.stop();
      final assetPath = url.startsWith('assets/') ? url.substring(7) : url;
      debugPrint('Asset path: $assetPath');
      await _player.play(AssetSource(assetPath), mode: PlayerMode.mediaPlayer);
      _isPlaying = true;
      debugPrint('Audio started playing');
    } catch (e) {
      debugPrint('Error playing audio: $e');
    }
  }

  static Future<void> pauseAudio() async {
    await _player.pause();
    _isPlaying = false;
  }

  static Future<void> resumeAudio() async {
    await _player.resume();
    _isPlaying = true;
  }

  static Future<void> stopAudio() async {
    await _player.stop();
    _isPlaying = false;
  }

  static bool get isPlaying => _isPlaying;

  static void setOnAudioComplete(VoidCallback? callback) {
    _onAudioComplete = callback;

    _player.onPlayerComplete.listen((_) {
      _isPlaying = false;
      _onAudioComplete?.call();
    });
  }

  static void dispose() {
    _player.dispose();
  }
}
