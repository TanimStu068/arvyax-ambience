import 'package:arvyax/screens/journal_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/ambience_provider.dart';
import '../widgets/mini_player.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/filter_chips_widget.dart';
import '../widgets/ambience_grid_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AmbienceProvider>(context, listen: false).loadAmbiences();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ArvyaX Ambiences'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const JournalScreen()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          SearchBarWidget(controller: _searchController),
          const FilterChipsWidget(),
          Expanded(child: const AmbienceGridWidget()),
          const MiniPlayer(),
        ],
      ),
    );
  }
}
