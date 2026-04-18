import 'package:flutter/material.dart';
import '../models/journal_entry.dart';

class MoodSelector extends StatelessWidget {
  final Mood selectedMood;
  final Function(Mood) onMoodSelected;

  const MoodSelector({
    super.key,
    required this.selectedMood,
    required this.onMoodSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'How do you feel?',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            for (final mood in Mood.values)
              _MoodOption(
                mood: mood,
                isSelected: selectedMood == mood,
                onTap: () => onMoodSelected(mood),
              ),
          ],
        ),
      ],
    );
  }
}

class _MoodOption extends StatelessWidget {
  final Mood mood;
  final bool isSelected;
  final VoidCallback onTap;

  const _MoodOption({
    required this.mood,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _getMoodColor(mood).withOpacity(isSelected ? 0.2 : 0.1),
              border: Border.all(
                color: isSelected ? _getMoodColor(mood) : Colors.transparent,
                width: 2,
              ),
            ),
            child: Icon(
              _getMoodIcon(mood),
              color: _getMoodColor(mood),
              size: 30,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            mood.toString().split('.').last,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? _getMoodColor(mood) : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getMoodIcon(Mood mood) {
    switch (mood) {
      case Mood.calm:
        return Icons.spa;
      case Mood.grounded:
        return Icons.terrain;
      case Mood.energized:
        return Icons.flash_on;
      case Mood.sleepy:
        return Icons.bedtime;
    }
  }

  Color _getMoodColor(Mood mood) {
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
