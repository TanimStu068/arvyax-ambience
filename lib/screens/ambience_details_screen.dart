import 'package:flutter/material.dart';
import '../models/ambience.dart';
import '../widgets/ambience_tag_and_duration.dart';
import '../widgets/ambience_description.dart';
import '../widgets/ambience_sensory_recipe.dart';
import '../widgets/ambience_start_button.dart';

class AmbienceDetailsScreen extends StatelessWidget {
  final Ambience ambience;

  const AmbienceDetailsScreen({super.key, required this.ambience});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.black.withOpacity(0.5), Colors.transparent],
                  ),
                  image: DecorationImage(
                    image: AssetImage(ambience.imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              title: Text(ambience.title),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AmbienceTagAndDuration(ambience: ambience),
                  const SizedBox(height: 16),
                  AmbienceDescription(ambience: ambience),
                  const SizedBox(height: 24),
                  AmbienceSensoryRecipe(ambience: ambience),
                  const SizedBox(height: 32),
                  AmbienceStartButton(ambience: ambience),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
