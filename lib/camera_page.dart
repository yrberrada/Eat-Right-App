import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:camera/camera.dart';

class CameraPage extends StatefulWidget {
  @override
  _CameraPageState createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  late CameraController _controller;
  late Future<void> _initializeControllerFuture;

  @override
  void initState() {
    super.initState();
    // Request camera permission on startup
    _requestCameraPermission();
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
          // Initialize the camera if permission is granted
          _initializeCamera();
        } else if (status.isPermanentlyDenied) {
          // If permission is permanently denied, prompt the user to enable it from settings
          openAppSettings();
        }
      }
    } else if (status.isGranted) {
      // Initialize the camera if permission is already granted
      _initializeCamera();
    } else if (status.isPermanentlyDenied) {
      // If permission is permanently denied, prompt the user to enable it from settings
      openAppSettings();
    }
  }

  Future<void> _initializeCamera() async {
    final cameras = await availableCameras();
    _controller = CameraController(
      cameras[0],
      ResolutionPreset.high,
    );
    _initializeControllerFuture = _controller.initialize();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Camera'),
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () {
              Navigator.pop(context); // Go back to home page
            },
          ),
        ],
      ),
      body: FutureBuilder<void>(
        future: _initializeControllerFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            return CameraPreview(_controller);
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          try {
            await _initializeControllerFuture;
            final image = await _controller.takePicture();
            // Handle the taken picture (e.g., display it or save it)
          } catch (e) {
            print(e);
          }
        },
        child: const Icon(Icons.camera),
      ),
    );
  }
}
