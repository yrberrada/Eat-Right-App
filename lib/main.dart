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

void main() async {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      // Add JournalViewModel here, so it's available app-wide
      create: (context) => JournalViewModel(),
      child: ChangeNotifierProvider(
        create: (context) => ImagePickerViewModel(),
        child: const MaterialApp(
          debugShowCheckedModeBanner: false,
          home: FirebaseDbFutureBuilder(homePage: AuthView(nextPage: HomePage())),
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});


  @override
  Widget build(BuildContext context) {
    return PageChangecontrollerView();
  }
}

