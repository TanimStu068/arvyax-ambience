import 'package:flutter/material.dart';
import '../models/journal_entry.dart';
import '../data/repositories/journal_repository.dart';
import '../data/services/storage_service.dart';

class JournalProvider extends ChangeNotifier {
  late JournalRepository _repository;
  List<JournalEntry> _entries = [];
  bool _isLoading = false;

  JournalProvider(StorageService storageService) {
    _repository = JournalRepository(storageService);
    loadEntries();
  }

  List<JournalEntry> get entries => _entries;
  bool get isLoading => _isLoading;

  Future<void> loadEntries() async {
    _isLoading = true;
    notifyListeners();

    _entries = await _repository.getEntries();

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addEntry(JournalEntry entry) async {
    await _repository.saveEntry(entry);
    await loadEntries();
  }

  Future<void> deleteEntry(String id) async {
    await _repository.deleteEntry(id);
    await loadEntries();
  }
}
