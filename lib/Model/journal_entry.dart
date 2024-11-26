import 'package:cloud_firestore/cloud_firestore.dart';

class JournalEntry {
  final String id;
  final String routine;
  final String mood;
  final int energyLevel;
  final DateTime date;

  JournalEntry({
    required this.id,
    required this.routine,
    required this.mood,
    required this.energyLevel,
    required this.date,
  });

  factory JournalEntry.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return JournalEntry(
      id: doc.id,
      routine: data['routine'],
      mood: data['mood'],
      energyLevel: data['energyLevel'],
      date: (data['date'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'routine': routine,
      'mood': mood,
      'energyLevel': energyLevel,
      'date': date,
    };
  }
}
