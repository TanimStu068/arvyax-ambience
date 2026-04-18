import 'package:flutter/material.dart';
import '../models/ambience.dart';

class AmbienceTagAndDuration extends StatelessWidget {
  final Ambience ambience;

  const AmbienceTagAndDuration({super.key, required this.ambience});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            ambience.tagString,
            style: TextStyle(
              color: Theme.of(context).primaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Row(
          children: [
            const Icon(Icons.timer, size: 16, color: Colors.grey),
            const SizedBox(width: 4),
            Text(ambience.formattedDuration),
          ],
        ),
      ],
    );
  }
}
