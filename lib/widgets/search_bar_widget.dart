import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/ambience_provider.dart';

class SearchBarWidget extends StatelessWidget {
  final TextEditingController controller;

  const SearchBarWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: 'Search ambiences...',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: Consumer<AmbienceProvider>(
            builder: (context, provider, child) {
              if (controller.text.isNotEmpty) {
                return IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    controller.clear();
                    provider.setSearchQuery('');
                  },
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
        onChanged: (value) {
          Provider.of<AmbienceProvider>(
            context,
            listen: false,
          ).setSearchQuery(value);
        },
      ),
    );
  }
}
