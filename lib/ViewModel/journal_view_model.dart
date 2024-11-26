import 'package:cross_file/cross_file.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../Model/FileStoreClient.dart';
import '../Model/journal_entry.dart';


class JournalViewModel extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<JournalEntry> _entries = [];

  List<JournalEntry> get entries => _entries;

  Future<void> fetchJournalEntries() async {
    try {
      QuerySnapshot snapshot = await _firestore.collection('journal').orderBy('date', descending: true).get();
      _entries = snapshot.docs.map((doc) => JournalEntry.fromFirestore(doc)).toList();
      notifyListeners();
    } catch (e) {
      print("Error fetching journal entries: $e");
    }
  }

  Future<void> addJournalEntry(JournalEntry entry, XFile? imageFile) async {
    try {
      String? imageUrl;
      if (imageFile != null) {
        imageUrl = await fileStoreUploadXFile(imageFile, 'journal_images', '.jpg');
      }

      await _firestore.collection('journal').add({
        ...entry.toMap(),
        'imageUrl': imageUrl ?? '',
      });

      _entries.insert(0, entry);
      notifyListeners();
    } catch (e) {
      print("Error adding journal entry: $e");
    }
  }
}
