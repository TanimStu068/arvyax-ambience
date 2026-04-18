import 'package:flutter/material.dart';

class ReflectionQuestion extends StatelessWidget {
  const ReflectionQuestion({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      'What is gently present with you right now?',
      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
    );
  }
}
