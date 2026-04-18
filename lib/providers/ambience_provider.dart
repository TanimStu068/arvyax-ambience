import 'package:flutter/material.dart';
import '../models/ambience.dart';
import '../data/repositories/ambience_repository.dart';

class AmbienceProvider extends ChangeNotifier {
  final AmbienceRepository _repository = AmbienceRepository();

  List<Ambience> _allAmbiences = [];
  List<Ambience> _filteredAmbiences = [];
  String _searchQuery = '';
  AmbienceTag? _selectedTag;
  bool _isLoading = false;

  List<Ambience> get ambiences => _filteredAmbiences;
  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;
  AmbienceTag? get selectedTag => _selectedTag;

  Future<void> loadAmbiences() async {
    _isLoading = true;
    notifyListeners();

    _allAmbiences = await _repository.loadAmbiences();
    _applyFilters();

    _isLoading = false;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  void setTagFilter(AmbienceTag? tag) {
    _selectedTag = tag;
    _applyFilters();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedTag = null;
    _applyFilters();
  }

  void _applyFilters() {
    _filteredAmbiences = _allAmbiences.where((ambience) {
      if (_selectedTag != null && ambience.tag != _selectedTag) {
        return false;
      }

      if (_searchQuery.isNotEmpty) {
        return ambience.title.toLowerCase().contains(
              _searchQuery.toLowerCase(),
            ) ||
            ambience.description.toLowerCase().contains(
              _searchQuery.toLowerCase(),
            );
      }

      return true;
    }).toList();

    notifyListeners();
  }

  Ambience? getAmbienceById(String id) {
    return _repository.getAmbienceById(id);
  }
}
