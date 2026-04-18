import 'package:flutter/material.dart';
import '../models/journal_entry.dart';

class JournalDetailDialog {
  static void show(BuildContext context, JournalEntry entry) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(entry.ambienceTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(entry.formattedDate),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: _getMoodColor(entry.mood).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Mood: ${entry.moodString}',
                style: TextStyle(color: _getMoodColor(entry.mood)),
              ),
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 16),
            Text(entry.journalText),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  static Color _getMoodColor(Mood mood) {
    switch (mood) {
      case Mood.calm:
        return Colors.blue;
      case Mood.grounded:
        return Colors.green;
      case Mood.energized:
        return Colors.orange;
      case Mood.sleepy:
        return Colors.purple;
    }
  }
}
