import 'package:arvyax/data/services/storage_service.dart';
import 'package:flutter/material.dart';
import 'providers/ambience_provider.dart';
import 'providers/journal_provider.dart';
import 'providers/player_provider.dart';
import 'providers/session_provider.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';
import 'package:provider/provider.dart';

class MyApp extends StatelessWidget {
  final StorageService storageService;

  const MyApp({super.key, required this.storageService});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AmbienceProvider()),
        ChangeNotifierProvider(
          create: (_) => JournalProvider(storageService),
        ),
        ChangeNotifierProvider(create: (_) => PlayerProvider()),
        ChangeNotifierProvider(
          create: (_) => SessionProvider(storageService),
        ),
      ],
      child: MaterialApp(
        title: 'ArvyaX Ambience',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        home: const HomeScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
