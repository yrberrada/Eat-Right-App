import 'package:flutter/material.dart';
import 'package:hot_dogs/main.dart';
import 'package:hot_dogs/View/ProfilePageView.dart';
import 'package:hot_dogs/View/RecipePageView.dart';
import 'package:hot_dogs/View/MealPlanPageView.dart';

class RecipePage extends StatelessWidget {
  const RecipePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RecipePageView(),

      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 6.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
                icon: const Icon(Icons.home),
                onPressed: () async {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HomePage()),
                  );
                }
            ),
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () async {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => RecipePage()),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.camera_alt),
              onPressed: () async {
                print("Camera Button Pressed");

                // Navigate to the CameraPage after permission is granted
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(builder: (context) => CameraPage()),
                // );
              },
            ),
            IconButton(
                icon: const Icon(Icons.person),
                onPressed: () async {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ProfilePage()),
                  );
                }
            ),
            IconButton(
                icon: const Icon(Icons.list),
                onPressed: () async {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MealPlanPage()),
                  );
                }
            ),
          ],
        ),
      ),
    );
  }
}
