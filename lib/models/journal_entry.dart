import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

enum Mood { calm, grounded, energized, sleepy }

class JournalEntry extends Equatable {
  final String id;
  final DateTime timestamp;
  final String ambienceTitle;
  final Mood mood;
  final String journalText;

  const JournalEntry({
    required this.id,
    required this.timestamp,
    required this.ambienceTitle,
    required this.mood,
    required this.journalText,
  });

  String get formattedDate {
    return '${timestamp.day}/${timestamp.month}/${timestamp.year} at ${timestamp.hour}:${timestamp.minute.toString().padLeft(2, '0')}';
  }

  String get moodString {
    switch (mood) {
      case Mood.calm:
        return 'Calm';
      case Mood.grounded:
        return 'Grounded';
      case Mood.energized:
        return 'Energized';
      case Mood.sleepy:
        return 'Sleepy';
    }
  }

  @override
  List<Object?> get props => [id, timestamp, ambienceTitle, mood, journalText];
}

class JournalEntryAdapter extends TypeAdapter<JournalEntry> {
  @override
  final int typeId = 0;

  @override
  JournalEntry read(BinaryReader reader) {
    return JournalEntry(
      id: reader.readString(),
      timestamp: DateTime.fromMillisecondsSinceEpoch(reader.readInt()),
      ambienceTitle: reader.readString(),
      mood: Mood.values[reader.readInt()],
      journalText: reader.readString(),
    );
  }

  @override
  void write(BinaryWriter writer, JournalEntry obj) {
    writer.writeString(obj.id);
    writer.writeInt(obj.timestamp.millisecondsSinceEpoch);
    writer.writeString(obj.ambienceTitle);
    writer.writeInt(obj.mood.index);
    writer.writeString(obj.journalText);
  }
}
