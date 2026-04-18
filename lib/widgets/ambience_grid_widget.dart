import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/ambience_provider.dart';
import '../screens/ambience_details_screen.dart';
import '../widgets/ambience_card.dart';

class AmbienceGridWidget extends StatelessWidget {
  const AmbienceGridWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AmbienceProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (provider.ambiences.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.search_off, size: 64, color: Colors.grey),
                const SizedBox(height: 16),
                const Text('No ambiences found'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => provider.clearFilters(),
                  child: const Text('Clear Filters'),
                ),
              ],
            ),
          );
        }

        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.75,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: provider.ambiences.length,
          itemBuilder: (context, index) {
            return AmbienceCard(
              ambience: provider.ambiences[index],
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AmbienceDetailsScreen(
                      ambience: provider.ambiences[index],
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
