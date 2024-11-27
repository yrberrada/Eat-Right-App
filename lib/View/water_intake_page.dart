import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../ViewModel/water_intake_view_model.dart';

class WaterIntakePage extends StatefulWidget {
  const WaterIntakePage({super.key});

  @override
  State<WaterIntakePage> createState() => _WaterIntakePageState();
}

class _WaterIntakePageState extends State<WaterIntakePage> {
  @override
  void initState() {
    super.initState();
    // Fetch water data from Firestore when the page loads
    final waterIntakeViewModel =
    Provider.of<WaterIntakeViewModel>(context, listen: false);
    waterIntakeViewModel.fetchWaterData();
  }

  @override
  Widget build(BuildContext context) {
    final waterIntakeViewModel = Provider.of<WaterIntakeViewModel>(context);
    final dailyGoal = waterIntakeViewModel.dailyGoal;
    final loggedIntake = waterIntakeViewModel.loggedIntake;

    double fillPercentage = loggedIntake / dailyGoal;
    fillPercentage = fillPercentage > 1.0 ? 1.0 : (fillPercentage < 0.0 ? 0.0 : fillPercentage);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Water Intake Tracker'),
        backgroundColor: Colors.green,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Expanded(
            child: Center(
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Image.asset(
                    'assets/image.png',
                    width: 250,
                    height: 500,
                    fit: BoxFit.contain,
                  ),
                  ClipRect(
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      heightFactor: fillPercentage,
                      child: Container(
                        width: 250,
                        height: 500,
                        color: Colors.blue.withOpacity(0.5),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Logged: $loggedIntake ml / $dailyGoal ml',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () => waterIntakeViewModel.logWater(250),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                child: const Text('+250 ml'),
              ),
              ElevatedButton(
                onPressed: () => waterIntakeViewModel.logWater(500),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                child: const Text('+500 ml'),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () => waterIntakeViewModel.logWater(-200),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                child: const Text('-200 ml'),
              ),
              ElevatedButton(
                onPressed: () => waterIntakeViewModel.logWater(-500),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                child: const Text('-500 ml'),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: waterIntakeViewModel.resetIntake,
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }
}
//