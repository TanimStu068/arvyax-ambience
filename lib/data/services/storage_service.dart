import 'dart:async';
import 'package:hive_flutter/hive_flutter.dart';
import '../../models/journal_entry.dart';
import '../../models/session_state.dart';

class StorageService {
  Box? _journalBox;
  Box? _sessionBox;
  Future<void>? _initFuture;

  Future<void> init() async {
    if (_initFuture != null) {
      return _initFuture!;
    }

    if (_journalBox != null && _sessionBox != null) {
      return;
    }

    _initFuture = _performInit();
    return _initFuture!;
  }

  Future<void> _performInit() async {
    try {
      _journalBox = await Hive.openBox('journal_entries');
      _sessionBox = await Hive.openBox('session_state');
    } catch (e) {
      print('Error initializing storage: $e');
      rethrow;
    }
  }

  Future<Box> get _journalBoxAsync async {
    if (_journalBox != null) return _journalBox!;
    await init();
    if (_journalBox == null) {
      throw StateError('Journal box failed to initialize');
    }
    return _journalBox!;
  }

  Future<Box> get _sessionBoxAsync async {
    if (_sessionBox != null) return _sessionBox!;
    await init();
    if (_sessionBox == null) {
      throw StateError('Session box failed to initialize');
    }
    return _sessionBox!;
  }

  Future<List<JournalEntry>> getJournalEntries() async {
    final box = await _journalBoxAsync;
    final entries = box.values.whereType<JournalEntry>().toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return entries;
  }

  Future<void> saveJournalEntry(JournalEntry entry) async {
    final box = await _journalBoxAsync;
    await box.put(entry.id, entry);
  }

  Future<void> deleteJournalEntry(String id) async {
    final box = await _journalBoxAsync;
    await box.delete(id);
  }

  Future<void> saveSessionState(SessionState state) async {
    final box = await _sessionBoxAsync;
    await box.put('current_session', state.toJson());
  }

  Future<SessionState?> getSessionState() async {
    final box = await _sessionBoxAsync;
    final data = box.get('current_session');
    if (data == null) return null;
    return SessionState.fromJson(Map<String, dynamic>.from(data));
  }

  Future<void> clearSessionState() async {
    final box = await _sessionBoxAsync;
    await box.delete('current_session');
  }
}
