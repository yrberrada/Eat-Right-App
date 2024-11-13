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
  int? _editingMealIndex;

  // add meal or edit if editing mode is active
  void _addOrEditMeal() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      setState(() {
        if (_editingMealIndex == null) {
          _mealPlan[_selectedDay]!.add(_mealName); // Add new meal
        } else {
          _mealPlan[_selectedDay]![_editingMealIndex!] = _mealName; // this is used to edit existing meal
          _editingMealIndex = null; // reset editing index
        }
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
                    String meal = entry.value;
                    return ListTile(
                      title: Text(meal),
                      leading: Icon(Icons.fastfood),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.edit, color: Colors.blue),
                            onPressed: () => _editMeal(index, meal),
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
