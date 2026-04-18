import 'package:flutter/material.dart';

class ReflectionJournalInput extends StatelessWidget {
  final TextEditingController controller;

  const ReflectionJournalInput({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLines: 6,
      decoration: InputDecoration(
        hintText: 'Write your thoughts here...',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
