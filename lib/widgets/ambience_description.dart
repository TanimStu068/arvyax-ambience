import 'package:flutter/material.dart';
import '../models/ambience.dart';

class AmbienceDescription extends StatelessWidget {
  final Ambience ambience;

  const AmbienceDescription({super.key, required this.ambience});

  @override
  Widget build(BuildContext context) {
    return Text(
      ambience.description,
      style: Theme.of(context).textTheme.bodyLarge,
    );
  }
}
