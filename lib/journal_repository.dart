// journal_repository.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'Model/journal_entry.dart';

class JournalRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<JournalEntry>> fetchJournalEntries(String userId) async {
    final querySnapshot = await _firestore
        .collection('journalEntries')
        .where('userId', isEqualTo: userId)
        .orderBy('date', descending: true)
        .get();

    return querySnapshot.docs.map((doc) => JournalEntry.fromFirestore(doc)).toList();
  }
}
