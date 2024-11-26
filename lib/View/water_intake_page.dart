import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../ViewModel/water_intake_view_model.dart';

class WaterIntakePage extends StatelessWidget {
  const WaterIntakePage({super.key});

  @override
  Widget build(BuildContext context) {
    final waterIntakeViewModel = Provider.of<WaterIntakeViewModel>(context);
    final dailyGoal = waterIntakeViewModel.dailyGoal;
    final loggedIntake = waterIntakeViewModel.loggedIntake;

    // used to calculate the water fill percentage
    double fillPercentage = loggedIntake / dailyGoal;
    fillPercentage = fillPercentage > 1.0 ? 1.0 : (fillPercentage < 0.0 ? 0.0 : fillPercentage);

    // Screen size for responsive layout
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    // Dynamic dimensions for the image and water bar
    final imageHeight = screenHeight * 0.7;
    final imageWidth = screenWidth * 0.6;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Water Intake Tracker'),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          // Person Drinking Image with Blue Water Fill
          Expanded(
            child: Center(
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  // Background Image (Larger size)
                  Image.asset(
                    'assets/image.png', // Replace with your asset path
                    width: imageWidth,
                    height: imageHeight,
                    fit: BoxFit.contain,
                  ),
                  // Blue Water Fill
                  ClipRect(
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      heightFactor: fillPercentage,
                      child: Container(
                        width: imageWidth,
                        height: imageHeight,
                        color: Colors.blue.withOpacity(0.5),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          // display Water Intake Progress
          Text(
            'Logged: $loggedIntake ml / $dailyGoal ml',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          // motivational Quote :)
          if (loggedIntake >= dailyGoal)
            const Text(
              'Congratulations! You met your goal! 💧',
              style: TextStyle(fontSize: 22, color: Colors.green),
            ),
          const SizedBox(height: 20),
          // Action Buttons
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
