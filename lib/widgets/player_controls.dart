import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/session_provider.dart';
import '../providers/player_provider.dart';
import '../data/services/audio_service.dart';
import 'player_progress_bar.dart';

class PlayerControls extends StatelessWidget {
  const PlayerControls({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<SessionProvider, PlayerProvider>(
      builder: (context, sessionProvider, playerProvider, child) {
        return Column(
          children: [
            PlayerProgressBar(sessionProvider: sessionProvider),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(
                    sessionProvider.currentSession?.isPlaying ?? false
                        ? Icons.pause_circle_filled
                        : Icons.play_circle_filled,
                    size: 64,
                    color: Colors.white,
                  ),
                  onPressed: () {
                    _togglePlayPause(sessionProvider);
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              sessionProvider.currentSession?.ambienceTitle ?? '',
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ],
        );
      },
    );
  }

  void _togglePlayPause(SessionProvider sessionProvider) {
    if (sessionProvider.currentSession?.isPlaying ?? false) {
      AudioService.pauseAudio();
      sessionProvider.togglePlayPause();
    } else {
      AudioService.resumeAudio();
      sessionProvider.togglePlayPause();
    }
  }
}
