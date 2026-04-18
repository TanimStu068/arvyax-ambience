import 'dart:convert';
import 'package:flutter/services.dart';
import '../../models/ambience.dart';

class AmbienceRepository {
  List<Ambience> _ambiences = [];

  Future<List<Ambience>> loadAmbiences() async {
    if (_ambiences.isNotEmpty) return _ambiences;

    try {
      final String response = await rootBundle.loadString(
        'assets/data/ambiences.json',
      );
      final List<dynamic> data = json.decode(response);

      _ambiences = data.map((json) => Ambience.fromJson(json)).toList();
      return _ambiences;
    } catch (e) {
      return _getFallbackAmbiences();
    }
  }

  List<Ambience> _getFallbackAmbiences() {
    return [
      const Ambience(
        id: '1',
        title: 'Forest Focus',
        tag: AmbienceTag.focus,
        durationSeconds: 180,
        description: 'Deep focus with forest sounds',
        sensoryRecipe: ['Breeze', 'Binaural', 'Soft Rain'],
        imageUrl: 'assets/images/forest.jpg',
        audioUrl: 'assets/audio/forest_ambience.mp3',
      ),
      const Ambience(
        id: '2',
        title: 'Ocean Calm',
        tag: AmbienceTag.calm,
        durationSeconds: 240,
        description: 'Relaxing ocean waves',
        sensoryRecipe: ['Warm Light', 'Mist', 'Soft Rain'],
        imageUrl: 'assets/images/ocean.jpg',
        audioUrl: 'assets/audio/forest_ambience.mp3',
      ),
    ];
  }

  Ambience? getAmbienceById(String id) {
    try {
      return _ambiences.firstWhere((a) => a.id == id);
    } catch (e) {
      return null;
    }
  }
}
