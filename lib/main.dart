import 'package:flutter/material.dart';
import 'package:hot_dogs/weight_tracker.dart';
import 'package:hot_dogs/Model/FirebaseUserDatabase.dart';
import 'package:hot_dogs/View/HomePageView.dart';
import 'package:hot_dogs/View/MealPlanPageView.dart';
import 'package:hot_dogs/View/AuthView.dart';
import 'package:hot_dogs/View/FirebaseDbFutureBuilder.dart';
import 'package:hot_dogs/View/PageChangerControllerView.dart';
import 'View/RecipePageNavBarView.dart';


void main() async {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FirebaseDbFutureBuilder(homePage: AuthView(nextPage: HomePage())),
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
