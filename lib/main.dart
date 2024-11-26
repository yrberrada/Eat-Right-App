import 'package:flutter/material.dart';
import 'package:hot_dogs/weight_tracker.dart';
import 'package:hot_dogs/Model/FirebaseUserDatabase.dart';
import 'package:hot_dogs/View/HomePageView.dart';
import 'package:hot_dogs/View/MealPlanPageView.dart';
import 'package:hot_dogs/View/AuthView.dart';
import 'package:hot_dogs/View/FirebaseDbFutureBuilder.dart';
import 'package:hot_dogs/View/PageChangerControllerView.dart';
import 'View/RecipePageNavBarView.dart';
import 'package:provider/provider.dart';
import 'ViewModel/image_picker_viewmodel.dart';
import 'View/CameraView.dart';
import 'View/journal_page.dart';
import 'ViewModel/journal_view_model.dart';
import 'View/water_intake_page.dart';
import 'ViewModel/water_intake_view_model.dart';
import 'package:firebase_core/firebase_core.dart';
void main() async {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => JournalViewModel()),
        ChangeNotifierProvider(create: (context) => ImagePickerViewModel()),
        ChangeNotifierProvider(create: (context) => WaterIntakeViewModel()), // Add WaterIntakeViewModel
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: FirebaseDbFutureBuilder(homePage: AuthView(nextPage: HomePage())),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageChangecontrollerView(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // navigate to Water Intake Tracker Page
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const WaterIntakePage()),
          );
        },
        child: const Icon(Icons.local_drink), // Icon representing the tracker
        tooltip: 'Water Intake Tracker',
      ),
    );
  }
}
//
