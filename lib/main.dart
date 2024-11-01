import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  _MyHomePageState createState() => _MyHomePageState();
}
class HomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0;

  static final List<Widget> _pages = <Widget>[

    // Home Page:
     SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(16.0),
              child:
                  Text(
                    "Hello [insert username]!",
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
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
            IconButton(
                icon: const Icon(Icons.list),
                onPressed: () async {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ProfilePage()),
                  );
                }
            ),
          ],
        ),
      ),
    );
  }
}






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
                    MaterialPageRoute(builder: (context) => ProfilePage()),
                  );
                }
            ),
          ],
        ),
      ),
     ),

    // Recipes Page:
    const SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // To add: Instead of SizedBox(height: 80), here we would add the search bar
                    SizedBox(height: 80),
                    Text(
                      "Recipe 1"
                ),
                SizedBox(height: 10),
                Text(
                  "Recipe 2"
                ),
                SizedBox(height: 10),
                Text(
                    "Recipe 3"
                )
              ],
            ),
            IconButton(
                icon: const Icon(Icons.list),
                onPressed: () async {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ProfilePage()),
                  );
                }
            ),
          ],
        ),
      ),
    ),
  ),

    // To add: Instead of Center(child: Text('Profile Page')), we would
    // add possibly SingleChildScrollView() with all the widgets included
    // in the profile page
    Center(child: Text('Profile Page')),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex], // Display the selected page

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
                    MaterialPageRoute(builder: (context) => ProfilePage()),
                  );
                }
            ),
          ],
        ),
      ),
    );
  }
}

