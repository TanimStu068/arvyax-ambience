import 'package:flutter/material.dart';

class ReflectionSessionInfo extends StatelessWidget {
  final String ambienceTitle;

  const ReflectionSessionInfo({super.key, required this.ambienceTitle});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Session: $ambienceTitle',
      style: TextStyle(color: Colors.grey[600]),
    );
  }
}
