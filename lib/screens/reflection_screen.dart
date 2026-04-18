import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../models/journal_entry.dart';
import '../providers/journal_provider.dart';
import '../providers/session_provider.dart';
import '../widgets/reflection_question.dart';
import '../widgets/reflection_session_info.dart';
import '../widgets/reflection_journal_input.dart';
import '../widgets/mood_selector.dart';
import '../widgets/reflection_save_button.dart';
import '../screens/journal_screen.dart';

class ReflectionScreen extends StatefulWidget {
  const ReflectionScreen({super.key});

  @override
  State<ReflectionScreen> createState() => _ReflectionScreenState();
}

class _ReflectionScreenState extends State<ReflectionScreen> {
  late final TextEditingController _journalController;
  late final Uuid _uuid;
  Mood _selectedMood = Mood.calm;

  @override
  void initState() {
    super.initState();
    _journalController = TextEditingController();
    _uuid = const Uuid();
  }

  @override
  void dispose() {
    _journalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sessionProvider = Provider.of<SessionProvider>(
      context,
      listen: false,
    );
    final ambienceTitle =
        sessionProvider.currentSession?.ambienceTitle ?? 'Unknown';

    return Scaffold(
      appBar: AppBar(title: const Text('Reflection'), elevation: 0),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ReflectionQuestion(),
                const SizedBox(height: 16),
                ReflectionSessionInfo(ambienceTitle: ambienceTitle),
                const SizedBox(height: 32),
                ReflectionJournalInput(controller: _journalController),
                const SizedBox(height: 24),
                _MoodSelectorWrapper(
                  selectedMood: _selectedMood,
                  onMoodSelected: (mood) {
                    setState(() {
                      _selectedMood = mood;
                    });
                  },
                ),
                const SizedBox(height: 32),
                _SaveButtonWrapper(onPressed: () => _saveReflection()),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _saveReflection() {
    if (_journalController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please write something before saving')),
      );
      return;
    }

    final sessionProvider = Provider.of<SessionProvider>(
      context,
      listen: false,
    );
    final journalProvider = Provider.of<JournalProvider>(
      context,
      listen: false,
    );

    final entry = JournalEntry(
      id: _uuid.v4(),
      timestamp: DateTime.now(),
      ambienceTitle: sessionProvider.currentSession?.ambienceTitle ?? 'Unknown',
      mood: _selectedMood,
      journalText: _journalController.text.trim(),
    );

    journalProvider.addEntry(entry);
    sessionProvider.endSession();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Reflection saved!')));

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const JournalScreen()),
      (route) => false,
    );
  }
}

class _MoodSelectorWrapper extends StatelessWidget {
  final Mood selectedMood;
  final Function(Mood) onMoodSelected;

  const _MoodSelectorWrapper({
    required this.selectedMood,
    required this.onMoodSelected,
  });

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: MoodSelector(
        selectedMood: selectedMood,
        onMoodSelected: onMoodSelected,
      ),
    );
  }
}

class _SaveButtonWrapper extends StatelessWidget {
  final VoidCallback onPressed;

  const _SaveButtonWrapper({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(child: ReflectionSaveButton(onPressed: onPressed));
  }
}
