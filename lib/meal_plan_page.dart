import 'package:flutter/material.dart';

class MealPlanPage extends StatefulWidget {
  @override
  _MealPlanPageState createState() => _MealPlanPageState();
}

class _MealPlanPageState extends State<MealPlanPage> {
  final _formKey = GlobalKey<FormState>();
  final Map<String, List<String>> _mealPlan = {
    'Monday': [],
    'Tuesday': [],
    'Wednesday': [],
    'Thursday': [],
    'Friday': [],
    'Saturday': [],
    'Sunday': [],
  };

  String _selectedDay = 'Monday';
  String _mealName = '';

  void _addMeal() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      setState(() {
        _mealPlan[_selectedDay]!.add(_mealName);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Added $_mealName to $_selectedDay!')),
      );
      _formKey.currentState!.reset();
    }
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
                    decoration: InputDecoration(labelText: 'Selet Day'),
                    items: _mealPlan.keys
                      .map((day) => DropdownMenuItem(
                      value: day,
                      child: Text(day),
                    ))
                      .toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedDay = value!;
                      });
                    },
                  ),
                  TextFormField(
                    decoration: InputDecoration(labelText: 'Meal Name'),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a meal name';
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _mealName = value!;
                    },
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _addMeal,
                    child: Text('Add Meal'),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            Text(
              'Your Weekly Meal Plan:',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            ..._mealPlan.keys.map((day) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    day,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  ..._mealPlan[day]!.map((meal) => ListTile(
                    title: Text(meal),
                    leading: Icon(Icons.fastfood),
                  )),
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