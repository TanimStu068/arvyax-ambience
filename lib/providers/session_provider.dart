import 'dart:async';
import 'package:flutter/material.dart';
import '../models/session_state.dart';
import '../data/services/storage_service.dart';

class SessionProvider extends ChangeNotifier {
  final StorageService _storageService;
  SessionState? _currentSession;
  Timer? _timer;

  SessionState? get currentSession => _currentSession;
  bool get hasActiveSession =>
      _currentSession != null && _currentSession!.isActive;

  SessionProvider(this._storageService) {
    _loadSavedSession();
  }

  Future<void> _loadSavedSession() async {
    _currentSession = await _storageService.getSessionState();
    notifyListeners();
  }

  void startSession(
    String ambienceId,
    String ambienceTitle,
    int durationSeconds,
  ) {
    _currentSession = SessionState(
      ambienceId: ambienceId,
      ambienceTitle: ambienceTitle,
      duration: durationSeconds,
      elapsedSeconds: 0,
      isPlaying: true,
      isActive: true,
    );
    _saveSession();
    _startTimer();
    notifyListeners();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_currentSession != null && _currentSession!.isPlaying) {
        final newElapsed = (_currentSession!.elapsedSeconds ?? 0) + 1;

        if (newElapsed >= (_currentSession!.duration ?? 0)) {
          endSession();
        } else {
          _currentSession = _currentSession!.copyWith(
            elapsedSeconds: newElapsed,
          );
          _saveSession();
          notifyListeners();
        }
      }
    });
  }

  void togglePlayPause() {
    if (_currentSession == null) return;

    _currentSession = _currentSession!.copyWith(
      isPlaying: !_currentSession!.isPlaying,
    );
    _saveSession();
    notifyListeners();
  }

  void endSession() {
    _timer?.cancel();
    _currentSession = null;
    _storageService.clearSessionState();
    notifyListeners();
  }

  void pauseSession() {
    if (_currentSession != null) {
      _currentSession = _currentSession!.copyWith(isPlaying: false);
      _saveSession();
      notifyListeners();
    }
  }

  void resumeSession() {
    if (_currentSession != null && _currentSession!.isActive) {
      _currentSession = _currentSession!.copyWith(isPlaying: true);
      _saveSession();
      _startTimer();
      notifyListeners();
    }
  }

  void _saveSession() {
    if (_currentSession != null) {
      _storageService.saveSessionState(_currentSession!);
    }
  }

  int getRemainingSeconds() {
    if (_currentSession == null) return 0;
    return (_currentSession!.duration ?? 0) -
        (_currentSession!.elapsedSeconds ?? 0);
  }

  double getProgress() {
    if (_currentSession == null) return 0;
    final duration = _currentSession!.duration ?? 1;
    final elapsed = _currentSession!.elapsedSeconds ?? 0;
    return elapsed / duration;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
