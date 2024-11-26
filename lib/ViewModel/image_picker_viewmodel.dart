import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerViewModel extends ChangeNotifier {
  final ImagePicker _picker = ImagePicker();

  // Store the selected image path
  String? _selectedImagePath;
  String? get selectedImagePath => _selectedImagePath;

  // Pick an image from the camera
  Future<void> pickImageFromCamera() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.camera);
      if (image != null) {
        _selectedImagePath = image.path; // Save the image path
        notifyListeners(); // Notify the UI
      }
    } catch (e) {
      debugPrint("Error picking image from camera: $e");
    }
  }
}
