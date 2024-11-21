import 'package:flutter/material.dart';
import 'package:hot_dogs/View/HomePageView.dart';
import 'package:hot_dogs/View/MealPlanPageView.dart';
import 'package:hot_dogs/View/AuthView.dart';
import 'package:hot_dogs/View/FirebaseDbFutureBuilder.dart';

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
    return HomePageView();
  }
}


class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              SizedBox(height: 60,),
              CircleAvatar(radius: 65,),
              Center(child: Text('User name')),
            ],
          ),
        ),
      ),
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
