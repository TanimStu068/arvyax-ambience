import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/ambience_provider.dart';
import '../widgets/tag_chip.dart';
import '../models/ambience.dart';

class FilterChipsWidget extends StatelessWidget {
  const FilterChipsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AmbienceProvider>(
      builder: (context, provider, child) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              TagChip(
                label: 'All',
                isSelected: provider.selectedTag == null,
                onTap: () => provider.setTagFilter(null),
              ),
              const SizedBox(width: 8),
              TagChip(
                label: 'Focus',
                isSelected: provider.selectedTag == AmbienceTag.focus,
                onTap: () => provider.setTagFilter(AmbienceTag.focus),
              ),
              const SizedBox(width: 8),
              TagChip(
                label: 'Calm',
                isSelected: provider.selectedTag == AmbienceTag.calm,
                onTap: () => provider.setTagFilter(AmbienceTag.calm),
              ),
              const SizedBox(width: 8),
              TagChip(
                label: 'Sleep',
                isSelected: provider.selectedTag == AmbienceTag.sleep,
                onTap: () => provider.setTagFilter(AmbienceTag.sleep),
              ),
              const SizedBox(width: 8),
              TagChip(
                label: 'Reset',
                isSelected: provider.selectedTag == AmbienceTag.reset,
                onTap: () => provider.setTagFilter(AmbienceTag.reset),
              ),
            ],
          ),
        );
      },
    );
  }
}
