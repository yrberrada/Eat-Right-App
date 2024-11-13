// journal_screen.dart
import 'package:flutter/material.dart';
import '../Model/journal_entry.dart';
import '../journal_view_model.dart';
import '../journal_repository.dart';
import 'package:provider/provider.dart';

class JournalScreen extends StatelessWidget {
  final String userId;

  JournalScreen({required this.userId});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => JournalViewModel(repository: JournalRepository())..fetchJournalEntries(userId),
      child: Consumer<JournalViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (viewModel.errorMessage != null) {
            return Center(child: Text(viewModel.errorMessage!));
          } else if (viewModel.journalEntries.isEmpty) {
            return Center(child: Text("No journal entries found"));
          } else {
            return Scaffold(
              appBar: AppBar(title: Text("My Journal Entries")),
              body: ListView.builder(
                itemCount: viewModel.journalEntries.length,
                itemBuilder: (context, index) {
                  final entry = viewModel.journalEntries[index];
                  return ListTile(
                    title: Text(entry.routine),
                    subtitle: Text('Mood: ${entry.mood}, Energy Level: ${entry.energyLevel}'),
                    trailing: Text('${entry.date.toLocal()}'.split(' ')[0]), // Format date as needed
                  );
                },
              ),
            );
          }
        },
      ),
    );
  }
}
