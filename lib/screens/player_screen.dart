import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/ambience_provider.dart';
import '../providers/session_provider.dart';
import '../providers/player_provider.dart';
import '../data/services/audio_service.dart';
import '../widgets/player_header.dart';
import '../widgets/player_breathing_animation.dart';
import '../widgets/player_controls.dart';
import '../screens/reflection_screen.dart';

class PlayerScreen extends StatefulWidget {
  const PlayerScreen({super.key});

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(seconds: 6),
      vsync: this,
    )..repeat(reverse: true);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final sessionProvider = Provider.of<SessionProvider>(
        context,
        listen: false,
      );
      final playerProvider = Provider.of<PlayerProvider>(
        context,
        listen: false,
      );

      playerProvider.setOnAudioComplete(() {
        if (mounted) {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const ReflectionScreen()),
          );
        }
      });

      if (sessionProvider.currentSession != null) {
        final ambience = Provider.of<AmbienceProvider>(
          context,
          listen: false,
        ).getAmbienceById(sessionProvider.currentSession!.ambienceId!);
        if (ambience != null) {
          AudioService.playAudio(ambience.audioUrl);
          playerProvider.setTotalDuration(
            Duration(seconds: ambience.durationSeconds),
          );
        } else {
          if (mounted) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('Ambience not found')));
            Navigator.of(context).pop();
          }
        }
      }
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return true;
      },
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.center,
              radius: 0.8,
              colors: [Colors.indigo.shade900, Colors.black],
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                const PlayerHeader(),
                Expanded(
                  child: PlayerBreathingAnimation(controller: _pulseController),
                ),
                const PlayerControls(),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
