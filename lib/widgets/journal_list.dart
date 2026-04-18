import 'package:flutter/material.dart';
import '../models/journal_entry.dart';
import 'journal_card.dart';

class JournalList extends StatelessWidget {
  final List<JournalEntry> entries;

  const JournalList({super.key, required this.entries});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: entries.length,
      itemBuilder: (context, index) {
        return JournalCard(entry: entries[index]);
      },
    );
  }
}
