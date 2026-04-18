import 'package:arvyax/data/services/audio_service.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/journal_entry.dart';
import 'data/services/storage_service.dart';
import 'myapp.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(JournalEntryAdapter());

  final storageService = StorageService();
  await storageService.init();

  AudioService.init();

  runApp(MyApp(storageService: storageService));
}
