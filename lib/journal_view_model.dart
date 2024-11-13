// journal_view_model.dart
import 'package:flutter/material.dart';
import 'Model/journal_entry.dart';
import 'journal_repository.dart';

class JournalViewModel extends ChangeNotifier {
  final JournalRepository _repository;
  List<JournalEntry> journalEntries = [];
  bool isLoading = false;
  String? errorMessage;

  JournalViewModel({required JournalRepository repository}) : _repository = repository;

  Future<void> fetchJournalEntries(String userId) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      journalEntries = await _repository.fetchJournalEntries(userId);
    } catch (e) {
      errorMessage = "Error loading journal entries";
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
