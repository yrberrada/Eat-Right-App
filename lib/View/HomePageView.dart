import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hot_dogs/Model/FirebaseUserDatabase.dart';
import 'package:hot_dogs/View/MealPlanPageView.dart';
import 'package:hot_dogs/View/MealPlanCalanderView.dart';
import 'package:hot_dogs/View/RecipePageNavBarView.dart';
import 'package:hot_dogs/main.dart';


class AsyncTextWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Text>(
      future: getName(), // Call your async function here
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator(); // Show a loading indicator while waiting
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        } else {
          return snapshot.data ?? Text('No data'); // Display the result
        }
      },
    );
  }
}

Future<Text> getName() async {
  var user = await FirebaseUserDatabase().getCurrentUser();
  String name = await user.getName();

  return Text(
    'Hello $name!',
    style: TextStyle(color: Colors.green, fontSize: 20, fontWeight: FontWeight.bold),

  );
}

class HomePageView extends StatefulWidget {
  @override
  _HomePageViewState createState() => _HomePageViewState();
}

class _HomePageViewState extends State<HomePageView> {

  List<String> quotes = ['Health is not about the weight you lose, but about the life you gain!', 'A healthy outside starts from the inside', 'Wellness is the key to a rich, fulfilling life', 'Remember to eat well!', 'The greatest wealth is health'];
  String quote = '';

  @override
  void initState() {
    super.initState();
    getName();
    quotes.shuffle();
    quote = quotes[0];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Padding(
                  padding: EdgeInsets.all(16.0),
                  child:
                  AsyncTextWidget()
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(24.0),
                decoration: BoxDecoration(
                  color: Colors.green[100],
                  border: Border.all(color: Colors.black, width: 4),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children:[
                    const Text(
                      "Recipe of the day:",
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      "This is an example of a recipe:\n"
                          "Ingredients: \n"
                          "- mushrooms\n"
                          "- butter\n"
                          "- pancakes\n"
                          "- chocolate\n"
                          "- fresh meat\n"
                          "Cooking time: 1 hour\n"
                          "Tips: Let it cool down after cooking is done.\n",
                      style: TextStyle(fontSize: 20),
                    ),
                    Image.network(
                      'https://www.tasteofhome.com/wp-content/uploads/2021/01/tasty-butter-chicken-curry-dish-from-indian-cuisine-1277362334.jpg?w=1200',
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(24.0),
                decoration: BoxDecoration(
                  color: Colors.green[100],
                  border: Border.all(color: Colors.black, width: 4),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Column(
                  children:[
                    Text(
                      "Calories left to eat today: \n500",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(24.0),
                decoration: BoxDecoration(
                  color: Colors.green[100],
                  border: Border.all(color: Colors.black, width: 4),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    InkWell(
                        child: Text('Meal PLan'),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => TheMealPlanPage()),
                          );
                        }
                    )
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(24.0),
                decoration: BoxDecoration(
                  color: Colors.green[100],
                  border: Border.all(color: Colors.black, width: 4),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children:[
                    Text(
                      "Quote of the day: \n"
                          "$quote",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ), // Display the selected page

      // Bottom Navigation Bar to switch between pages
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
