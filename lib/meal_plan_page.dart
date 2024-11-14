import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MealPlanPage extends StatefulWidget {
  const MealPlanPage({super.key});

  @override
  _MealPlanPageState createState() => _MealPlanPageState();
}

class _MealPlanPageState extends State<MealPlanPage> {
  final _formKey = GlobalKey<FormState>();
  final Map<String, List<Map<String, dynamic>>> _mealPlan = {
    'Monday': [],
    'Tuesday': [],
    'Wednesday': [],
    'Thursday': [],
    'Friday': [],
    'Saturday': [],
    'Sunday': [],
  };

  String _selectedMealTime = 'Breakfast';
  String _selectedDay = 'Monday';
  final List<String> _mealTime = ['Breakfast', 'Lunch', 'Dinner'];
  String _mealName = '';
  String _mealCalories = '';
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  int? _editingMealIndex;

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  Future<void> _loadMeals() async {
    final querySnapshot = await _firestore.collection('meals').get();
    setState(() {
      for (var doc in querySnapshot.docs) {
        final data = doc.data();
        final day = data['day'] as String;
        final time = data['time'] as String;
        final meal = data['meal'] as String;
        final calories = data['calories'] as int;
        _mealPlan[day]?.add({'meal': meal, 'time': time, 'calories': calories});
      }
    });
  }

  // add meal or edit if editing mode is active
  Future<void> _addOrEditMeal() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      int calories = int.tryParse(_mealCalories) ?? 0;

      setState(() {
        if (_editingMealIndex == null) {
          _mealPlan[_selectedDay]!.add({
            'time': _selectedMealTime,
            'meal': _mealName,
            'calories': calories,
          }); // Add new meal
        } else {
          _mealPlan[_selectedDay]![_editingMealIndex!] = _mealName as Map<String, dynamic>; // this is used to edit existing meal
          _editingMealIndex = null; // reset editing index
        }
      });

      await _firestore.collection('meals').add({
        'day': _selectedDay,
        'time': _selectedMealTime,
        'meal': _mealName,
        'calories': calories,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_editingMealIndex == null
            ? 'Added $_mealName to $_selectedDay!'
            : 'Updated meal to $_mealName on $_selectedDay!')),
      );
      _formKey.currentState!.reset();
    }
  }

  // will remove a meal from the list
  void _removeMeal(int index) {
    setState(() {
      _mealPlan[_selectedDay]!.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Removed meal from $_selectedDay')),
    );
  }

  // Initiate edit mode for a specific meal
  void _editMeal(int index, String mealName) {
    setState(() {
      _mealName = mealName;
      _editingMealIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Weekly Meal Planner'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  DropdownButtonFormField<String>(
                    value: _selectedDay,
                    decoration: InputDecoration(labelText: "Select Day"),
                    items: _mealPlan.keys.map((day) {
                      return DropdownMenuItem(
                        value: day,
                        child: Text(day),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedDay = value!;
                      });
                    },
                  ),
                  DropdownButtonFormField<String>(
                    value: _selectedMealTime,
                    decoration: const InputDecoration(labelText: 'Select Time'),
                    items: _mealTime
                      .map((time) => DropdownMenuItem(
                      value: time,
                      child: Text(time),
                    ))
                      .toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedMealTime = value!;
                      });
                    },
                  ),
                  TextFormField(
                    initialValue: _mealName,
                    decoration: InputDecoration(labelText: "Meal Name"),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter a meal name";
                      }
                      return null;
                    },
                    onSaved: (value) => _mealName = value!,
                  ),
                  TextFormField(
                    decoration: const InputDecoration(labelText: 'Meal Calories'),
                    keyboardType: TextInputType.number,
                    onSaved: (value) {
                      _mealCalories = value ?? '';
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a meal calories';
                      }
                      if (int.tryParse(value) == null) {
                        return 'Please enter a valid number';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _addOrEditMeal,
                    child: Text(_editingMealIndex == null ? 'Add Meal' : 'Update Meal'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Text(
              'Your Weekly Meal Plan:',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ..._mealPlan.keys.map((day) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    day,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  ..._mealPlan[day]!.asMap().entries.map((entry) {
                    int index = entry.key;
                    Map<String, dynamic> meal = entry.value;
                    return ListTile(
                      title: Text('${meal['meal']} (${meal['time']})'),
                      subtitle: Text('Calories: ${meal['calories']}'),
                      leading: Icon(Icons.fastfood),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.edit, color: Colors.blue),
                            onPressed: () => _editMeal(index, meal as String),
                          ),
                          IconButton(
                            icon: Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _removeMeal(index),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                  Divider(),
                ],
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
