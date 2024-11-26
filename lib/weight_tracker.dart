import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class WeightTrackerScreen extends StatefulWidget {
  const WeightTrackerScreen({Key? key}) : super(key: key);

  @override
  _WeightTrackerScreenState createState() => _WeightTrackerScreenState();
}

class _WeightTrackerScreenState extends State<WeightTrackerScreen> {
 List<WeightData>  weightData = [];

 final TextEditingController weightController = TextEditingController();
 DateTime? selectedDate;

 final List<String> healthTips = [
   "Drink at least 8 glasses of water daily.",
   "Include more vegetables and fruits in your meals.",
   "Avoid sugary drinks and processed foods.",
   "Choose whole grains over refined grains.",
   "Choose lean protein sources.",
   "Maintain a balanced diet.",
   "Chew your food slowly to aid digestion.",
   "Eat smaller, more frequent meals to manage hunger.",
   "Include healthy fats in your diet.",
   "Try to prepare meals at home instead of eating out.",
   "Try to include fermented foods for gut health.",
   "Include omega-3 fatty acids in your diet.",
   "Avoid liquid calories, such as sugary drinks and juices.",
   "Snack on fruits or vegetables to satisfy hunger.",
   "Be mindful of portion sizes to avoid overeating.",
   "Stay consistent with your meals throughout the day.",
 ];

 late Timer _tipTimer;
 String currentTip = "";
 double tipPosition = 300;

 @override
  void initState() {
    super.initState();
    currentTip = _getRandomTip();

    _tipTimer = Timer.periodic(Duration(seconds: 10), (timer) {
      setState(() {
        currentTip = _getRandomTip();
      });
    });
  }

  @override
  void dispose() {
   _tipTimer.cancel();
   super.dispose();
  }

 @override
 Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(
       title: Text('Weight Tracker'),
     ),
     body: Column(
         children: [
           Padding(
             padding: const EdgeInsets.all(16.0),
             child: Row(
               children: [
                 Expanded(
                   child: TextField(
                     controller: weightController,
                     keyboardType: TextInputType.number,
                     decoration: InputDecoration(
                       labelText: 'Enter Weight (kg)',
                       border: OutlineInputBorder(),
                     ),
                   ),
                 ),
                 const SizedBox(width: 10),
                 ElevatedButton(
                   onPressed: () => _selectDate(context),
                   child: Text(selectedDate == null ? 'Select Date' : _formatDate(selectedDate!)),
                 ),
                 const SizedBox(width: 10),
                 ElevatedButton(
                   onPressed: _addWeightEntry,
                   child: Text('Add'),
                 ),
               ],
             ),
           ),
           Expanded(
             child: Padding(
               padding: const EdgeInsets.all(16.0),
               child: LineChart(
                 LineChartData(
                   gridData: FlGridData(show: true),
                   titlesData: FlTitlesData(
                     bottomTitles: AxisTitles(
                       sideTitles: SideTitles(
                         showTitles: true,
                         interval: 15,
                         getTitlesWidget: (value, meta) {
                           final date = weightData.isNotEmpty
                               ? weightData[0].date.add(Duration(days: value.toInt()))
                               : DateTime.now();
                           return Text(
                             '${date.month}/${date.day}',
                             style: TextStyle(fontSize: 10),
                           );
                           },
                       ),
                     ),
                     leftTitles: AxisTitles(
                       sideTitles: SideTitles(
                         showTitles: true,
                         interval: 2,
                         getTitlesWidget: (value, meta) {
                           return Text(
                             value.toInt().toString(),
                             style: TextStyle(fontSize: 10),
                           );
                           },
                       ),
                     ),
                   ),
               borderData: FlBorderData(
                 show: true,
                 border: Border.all(color: Colors.grey),
               ),
                 lineBarsData: [
                   LineChartBarData(
                     isCurved: true,
                     spots: weightData
                       .map((data) => FlSpot(
                       data.date.difference(weightData.first.date).inDays.toDouble(),
                       data.weight))
                       .toList(),
                     belowBarData:
                       BarAreaData(show: true, color: Colors.lightBlue.withOpacity(0.3)),
                     dotData: FlDotData(show: true),
                     color: Colors.blue,
                   ),
                 ],
               ),
             ),
           ),
         ),

     Container(
         color: Colors.green.withOpacity(0.8),
         width: double.infinity,
         height: 50,
         child: Marquee(
           text: currentTip,
           style: TextStyle(color: Colors.white, fontSize: 16),
         ),
     ),
         ],
     ),
   );
 }

 void _addWeightEntry() {
   if (weightController.text.isEmpty || selectedDate == null) {
     ScaffoldMessenger.of(context).showSnackBar(
       SnackBar(content: Text('Please enter a weight and select a date')),
     );
     return;
   }

   setState(() {
     weightData.add(WeightData(selectedDate!, double.parse(weightController.text)));
     weightData.sort((a, b) => a.date.compareTo(b.date));
     weightController.clear();
     selectedDate = null;
   });
 }

 Future<void> _selectDate(BuildContext context) async {
   final DateTime? picked = await showDatePicker(
     context: context,
     initialDate: DateTime.now(),
     firstDate: DateTime(2000),
     lastDate: DateTime.now(),
   );
   if (picked != null && picked != selectedDate) {
     setState(() {
       selectedDate = picked;
     });
   }
 }

 String _formatDate(DateTime date) {
   return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
 }

 String _getRandomTip() {
   final random = Random();
   return healthTips[random.nextInt(healthTips.length)];
 }
}

class WeightData {
  final DateTime date;
  final double weight;

  WeightData(this.date, this.weight);
}

class Marquee extends StatefulWidget {
  final String text;
  final TextStyle style;

  Marquee({required this.text, required this.style});

  @override
  _MarqueeState createState() => _MarqueeState();
}

class _MarqueeState extends State<Marquee> {
  double position = 0;
  late double screenWidth;

  @override
  void initState() {
    super.initState();
    _startScrolling();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    screenWidth = MediaQuery.of(context).size.width;
    position = screenWidth;
  }

  void _startScrolling() {
    Timer.periodic(Duration(milliseconds: 16), (timer) {
      setState(() {
        position -= 1;
        if (position < -widget.text.length * 10) {
          position = MediaQuery.of(context).size.width;
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: position,
          child: Text(widget.text, style: widget.style),
        ),
      ],
    );
  }
}