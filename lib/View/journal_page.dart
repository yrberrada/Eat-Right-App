import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../Model/journal_entry.dart';
import '../ViewModel/journal_view_model.dart';
import 'package:image_picker/image_picker.dart';  // For picking images

class JournalPage extends StatelessWidget {
  const JournalPage({super.key});

  @override
  Widget build(BuildContext context) {
    final picker = ImagePicker();  // Image picker for selecting images

    return Scaffold(
      appBar: AppBar(title: const Text('Journal')),
      body: Column(
        children: [
          Expanded(
            child: Consumer<JournalViewModel>(
              builder: (context, journalViewModel, child) {
                return ListView.builder(
                  itemCount: journalViewModel.entries.length,
                  itemBuilder: (context, index) {
                    final entry = journalViewModel.entries[index];
                    return ListTile(
                      title: Text(entry.routine),
                      subtitle: Text('Mood: ${entry.mood}, Energy: ${entry.energyLevel}'),
                      trailing: Text('${entry.date.toLocal()}'),
                    );
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () async {
                final pickedFile = await picker.pickImage(source: ImageSource.gallery);
                final imageFile = pickedFile != null ? XFile(pickedFile.path) : null;

                final newEntry = JournalEntry(
                  id: '',
                  routine: 'Morning Workout',
                  mood: 'Happy',
                  energyLevel: 8,
                  date: DateTime.now(),
                );

                await context.read<JournalViewModel>().addJournalEntry(newEntry, imageFile);
              },
              child: const Text('Add Journal Entry'),
            ),
          ),
        ],
      ),
    );
  }
}
