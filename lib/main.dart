import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/services.dart';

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
              child: Text(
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
                children: [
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
                children: [
                  Text(
                    "Calories left to eat today: \n500",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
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
                children: [
                  Text(
                    "Quote of the day: \n"
                        "Remember to eat right!",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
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
                  Text("Recipe 1"),
                  SizedBox(height: 10),
                  Text("Recipe 2"),
                  SizedBox(height: 10),
                  Text("Recipe 3"),
                ],
              ),
            ),
          ],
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

  // Function to handle camera permission request
  Future<void> _requestCameraPermission() async {
    var status = await Permission.camera.status;

    if (status.isDenied) {
      // Show a custom dialog explaining why you need the camera permission
      bool? isAccepted = await showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text("Camera Permission Needed"),
            content: const Text("This app needs access to your camera to take pictures."),
            actions: [
              TextButton(
                child: const Text("Deny"),
                onPressed: () {
                  Navigator.of(context).pop(false);
                },
              ),
              TextButton(
                child: const Text("Accept"),
                onPressed: () {
                  Navigator.of(context).pop(true);
                },
              ),
            ],
          );
        },
      );

      if (isAccepted == true) {
        // Request the camera permission if the user accepted
        status = await Permission.camera.request();
        if (status.isGranted) {
          // Permission granted, proceed with camera usage
          await CameraService.startCamera();
        } else if (status.isPermanentlyDenied) {
          // If permission is permanently denied, prompt the user to enable it from settings
          openAppSettings();
        }
      }
    } else if (status.isGranted) {
      // Permission already granted, proceed with camera usage
      await CameraService.startCamera();
    } else if (status.isPermanentlyDenied) {
      // If permission is permanently denied, prompt the user to enable it from settings
      openAppSettings();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex], // Display the selected page
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 6.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: const Icon(Icons.home),
              onPressed: () => _onItemTapped(0),
            ),
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () => _onItemTapped(1),
            ),
            // Camera button that requests permission when pressed
            IconButton(
              icon: const Icon(Icons.camera_alt),
              onPressed: () async {
                print("Camera Button Pressed");
                await _requestCameraPermission();
                // This will now only request permission when the button is clicked
              },
            ),
            IconButton(
              icon: const Icon(Icons.person),
              onPressed: () => _onItemTapped(2),
            ),
          ],
        ),
      ),
    );
  }
}

class CameraService {
  static const platform = MethodChannel('com.grouphotdogs.hot_dogs/camera');

  static Future<void> startCamera() async {
    try {
      await platform.invokeMethod('startCamera');
      print('Camera started successfully.');
    } catch (e) {
      print('Failed to start camera: $e');
    }
  }
}
