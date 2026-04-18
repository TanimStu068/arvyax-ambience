import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/ambience.dart';
import '../providers/session_provider.dart';
import '../screens/player_screen.dart';

class AmbienceStartButton extends StatelessWidget {
  final Ambience ambience;

  const AmbienceStartButton({super.key, required this.ambience});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          Provider.of<SessionProvider>(
            context,
            listen: false,
          ).startSession(ambience.id, ambience.title, ambience.durationSeconds);
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PlayerScreen()),
          );
        },
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
        child: const Text('Start Session', style: TextStyle(fontSize: 18)),
      ),
    );
  }
}
