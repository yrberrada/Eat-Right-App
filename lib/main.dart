import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';  // Added to manage permissions
import 'package:camera/camera.dart'; // Import the camera package
import 'package:flutter/services.dart';  // Import this for platform channels




Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();  // Ensure Flutter binding
  runApp(const MyApp());
}

// Main widget of the app
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Eat Right',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: const HomePage(),  // Initial page of the app
    );
  }
}

// Home page widget with navigation buttons
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();  // Correct state class creation
}

// State class for HomePage
class _HomePageState extends State<HomePage> {
  static const platform = MethodChannel('com.hotdogs/navigation');  // Define the platform channel

  @override
  void initState() {
    super.initState();

    // Method channel to handle navigation
    platform.setMethodCallHandler((MethodCall call) async {
      if (call.method == "navigateToHome") {
        // Navigation logic (if needed) can go here
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Eat Right Home Page'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CameraPage()),
                );
              },
              child: const Text('Open Camera'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const RecipePage()),
                );
              },
              child: const Text('Show Recipes'),
            ),
          ],
        ),
      ),
    );
  }
}




// Camera page widget where the camera preview is displayed
class CameraPage extends StatefulWidget {
  const CameraPage({super.key});

  @override
  _CameraPageState createState() => _CameraPageState();
}

// State class to handle camera logic and UI
class _CameraPageState extends State<CameraPage> {
  late CameraController _controller;  // Camera controller
  late Future<void> _initializeControllerFuture;  // Future to track initialization

  @override
  void initState() {
    super.initState();
    _checkCameraPermissionAndInitialize();  // Check permission and initialize camera
  }

  // Method to check camera permission and initialize the camera
  Future<void> _checkCameraPermissionAndInitialize() async {
    // Check if camera permission is granted
    if (await Permission.camera.request().isGranted) {
      final cameras = await availableCameras(); // Fetch available cameras
      _controller = CameraController(
        cameras.first,
        ResolutionPreset.high,
      );
      _initializeControllerFuture = _controller.initialize();
      setState(() {}); // Update UI after initialization
    } else {
      // Handle permission denied scenario
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Camera permission denied. Please enable it in settings.'),
        ),
      );
      // Optionally, navigate back or show an alternative view
      Navigator.pop(context); // Navigate back to the previous screen
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Camera'),
      ),
      body: FutureBuilder<void>(
        future: _initializeControllerFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            return CameraPreview(_controller);  // Show the camera preview
          } else {
            return const Center(child: CircularProgressIndicator());  // Show loading indicator
          }
        },
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();  // Dispose of the controller when done
    super.dispose();
  }
}

// Recipe page widget displaying a list of recipes
class RecipePage extends StatelessWidget {
  const RecipePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipes'),
      ),
      body: ListView(
        children: List.generate(11, (index) {
          return Column(
            children: [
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
                      child: Text('Open the recipe $index'),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => TheRecipePage(n: index),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          );
        }),
      ),
    );
  }
}

// Individual recipe page displaying recipe details
class TheRecipePage extends StatelessWidget {
  final int n;  // Recipe index

  const TheRecipePage({super.key, required this.n});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Recipe $n'),
      ),
      body: Center(
        child: Text('Details for Recipe $n'),  // Placeholder for recipe details
      ),
    );
  }
}
