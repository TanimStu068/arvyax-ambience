import 'package:flutter/material.dart';
import '../models/ambience.dart';

class AmbienceSensoryRecipe extends StatelessWidget {
  final Ambience ambience;

  const AmbienceSensoryRecipe({super.key, required this.ambience});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Sensory Recipe',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          children: ambience.sensoryRecipe.map((item) {
            return Chip(
              label: Text(item),
              backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
            );
          }).toList(),
        ),
      ],
    );
  }
}
