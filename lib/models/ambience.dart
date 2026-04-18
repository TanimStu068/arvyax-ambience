import 'package:equatable/equatable.dart';

enum AmbienceTag { focus, calm, sleep, reset }

class Ambience extends Equatable {
  final String id;
  final String title;
  final AmbienceTag tag;
  final int durationSeconds;
  final String description;
  final List<String> sensoryRecipe;
  final String imageUrl;
  final String audioUrl;

  const Ambience({
    required this.id,
    required this.title,
    required this.tag,
    required this.durationSeconds,
    required this.description,
    required this.sensoryRecipe,
    required this.imageUrl,
    required this.audioUrl,
  });

  String get tagString {
    switch (tag) {
      case AmbienceTag.focus:
        return 'Focus';
      case AmbienceTag.calm:
        return 'Calm';
      case AmbienceTag.sleep:
        return 'Sleep';
      case AmbienceTag.reset:
        return 'Reset';
    }
  }

  String get formattedDuration {
    final minutes = durationSeconds ~/ 60;
    final seconds = durationSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  List<Object?> get props => [id, title, tag, durationSeconds];

  factory Ambience.fromJson(Map<String, dynamic> json) {
    return Ambience(
      id: json['id'],
      title: json['title'],
      tag: _parseTag(json['tag']),
      durationSeconds: json['durationSeconds'],
      description: json['description'],
      sensoryRecipe: List<String>.from(json['sensoryRecipe']),
      imageUrl: json['imageUrl'],
      audioUrl: json['audioUrl'],
    );
  }

  static AmbienceTag _parseTag(String tag) {
    switch (tag.toLowerCase()) {
      case 'focus':
        return AmbienceTag.focus;
      case 'calm':
        return AmbienceTag.calm;
      case 'sleep':
        return AmbienceTag.sleep;
      case 'reset':
        return AmbienceTag.reset;
      default:
        return AmbienceTag.calm;
    }
  }
}
