import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../ViewModel/image_picker_viewmodel.dart';
import 'dart:io';

class CameraView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final imagePickerViewModel = Provider.of<ImagePickerViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Camera View'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Show the selected image if available
            imagePickerViewModel.selectedImagePath != null
                ? Image.file(
              File(imagePickerViewModel.selectedImagePath!),
              width: 300,
              height: 300,
              fit: BoxFit.cover,
            )
                : const Text('No image selected'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await imagePickerViewModel.pickImageFromCamera();
              },
              child: const Text('Open Camera'),
            ),
          ],
        ),
      ),
    );
  }
}
