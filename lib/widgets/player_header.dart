import 'package:arvyax/data/services/audio_service.dart';
import 'package:arvyax/screens/reflection_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/session_provider.dart';

class PlayerHeader extends StatelessWidget {
  const PlayerHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          Consumer<SessionProvider>(
            builder: (context, provider, child) {
              final remaining = provider.getRemainingSeconds();
              final minutes = remaining ~/ 60;
              final seconds = remaining % 60;
              return Text(
                '$minutes:${seconds.toString().padLeft(2, '0')}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.close, color: Colors.white),
            onPressed: () => _showEndSessionDialog(context),
          ),
        ],
      ),
    );
  }

  void _showEndSessionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('End Session?'),
        content: const Text('Your progress will be saved.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _endSession(context);
            },
            child: const Text('End'),
          ),
        ],
      ),
    );
  }

  void _endSession(BuildContext context) {
    final sessionProvider = Provider.of<SessionProvider>(
      context,
      listen: false,
    );
    AudioService.stopAudio();
    sessionProvider.endSession();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const ReflectionScreen()),
    );
  }
}
