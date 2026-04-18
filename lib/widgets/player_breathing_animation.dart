import 'package:flutter/material.dart';

class PlayerBreathingAnimation extends StatelessWidget {
  final AnimationController controller;

  const PlayerBreathingAnimation({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, child) {
          return Container(
            width: 200 + (controller.value * 100),
            height: 200 + (controller.value * 100),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Colors.white.withOpacity(0.3),
                  Colors.white.withOpacity(0.1),
                  Colors.transparent,
                ],
                stops: const [0, 0.5, 1],
              ),
            ),
            child: const Center(
              child: Icon(Icons.music_note, size: 60, color: Colors.white),
            ),
          );
        },
      ),
    );
  }
}
