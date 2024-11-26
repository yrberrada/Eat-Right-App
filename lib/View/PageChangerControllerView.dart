import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:hot_dogs/View/CameraView.dart';
import 'package:hot_dogs/View/ErrorPageView.dart';

import 'package:hot_dogs/View/HomePageView.dart';
import 'package:hot_dogs/View/RecipePageNavBarView.dart';
import 'package:hot_dogs/View/ProfilePageView.dart';
import 'package:hot_dogs/View/MealPlanPageView.dart';
import 'package:hot_dogs/View/RecipePageView.dart';
import 'package:hot_dogs/weight_tracker.dart';

class PageChangecontrollerView extends StatefulWidget {

  const PageChangecontrollerView({super.key});

  @override
  State<StatefulWidget> createState() => _PageChangeControllerState();
}

class _PageChangeControllerState extends State<PageChangecontrollerView> {

  int _page = 0;

  final List<Widget> _View = [
    HomePageView(),
    RecipePageView(),
    CameraView(),
    ProfilePage(),
    MealPlanPage(),
    WeightTrackerScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.transparent,
        buttonBackgroundColor: Colors.green,
        color: Colors.green,
        animationDuration: const Duration(milliseconds: 300),
        items: const <Widget>[
          Icon(Icons.home, size: 26, color: Colors.white,),
          Icon(Icons.search, size: 26, color: Colors.white,),
          Icon(Icons.camera_alt, size: 26, color: Colors.white,),
          Icon(Icons.person, size: 26, color: Colors.white,),
          Icon(Icons.list, size: 26, color: Colors.white,),
          Icon(Icons.accessibility, size: 26, color: Colors.white,),
        ],
        onTap: (index) {
          setState(() {
            _page = index;
          });
        },
      ),
      body: _View[_page],
    );
  }

}