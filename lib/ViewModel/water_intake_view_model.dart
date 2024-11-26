import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class WaterIntakeViewModel extends ChangeNotifier {
  int _dailyGoal = 2000; // Default daily goal in ml
  int _loggedIntake = 0;

  int get dailyGoal => _dailyGoal;
  int get loggedIntake => _loggedIntake;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Log water and update Firestore
  Future<void> logWater(int amount) async {
    _loggedIntake += amount;
    if (_loggedIntake < 0) {
      _loggedIntake = 0; // prevent negative water intake
    }
    await _firestore.collection('water_tracker').doc('user_1').set({
      'loggedIntake': _loggedIntake,
      'dailyGoal': _dailyGoal,
    });
    notifyListeners();
  }

  // reset intake and update Firestore
  Future<void> resetIntake() async {
    _loggedIntake = 0;
    await _firestore.collection('water_tracker').doc('user_1').set({
      'loggedIntake': _loggedIntake,
      'dailyGoal': _dailyGoal,
    });
    notifyListeners();
  }

  // used to fetch data from Firestore
  Future<void> fetchWaterData() async {
    try {
      DocumentSnapshot doc = await _firestore.collection('water_tracker').doc('user_1').get();
      if (doc.exists) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        _loggedIntake = data['loggedIntake'] ?? 0;
        _dailyGoal = data['dailyGoal'] ?? 2000;
        notifyListeners();
      } else {
        // initialize data if it doesn't exist
        await _firestore.collection('water_tracker').doc('user_1').set({
          'loggedIntake': _loggedIntake,
          'dailyGoal': _dailyGoal,
        });
      }
    } catch (e) {
      print('Error fetching water data: $e');
    }
  }
}
//