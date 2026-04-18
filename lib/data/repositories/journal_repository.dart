import '../../models/journal_entry.dart';
import '../services/storage_service.dart';

class JournalRepository {
  final StorageService _storageService;

  JournalRepository(this._storageService);

  Future<List<JournalEntry>> getEntries() async {
    return await _storageService.getJournalEntries();
  }

  Future<void> saveEntry(JournalEntry entry) async {
    await _storageService.saveJournalEntry(entry);
  }

  Future<void> deleteEntry(String id) async {
    await _storageService.deleteJournalEntry(id);
  }
}
