import 'package:flutter/material.dart';
import 'package:hot_dogs/Model/FirebaseUserDatabase.dart';
import 'package:hot_dogs/View/HomePageView.dart';
import 'package:hot_dogs/View/MealPlanPageView.dart';
import 'package:hot_dogs/View/AuthView.dart';
import 'package:hot_dogs/View/FirebaseDbFutureBuilder.dart';
import 'package:hot_dogs/View/PageChangerControllerView.dart';
import 'View/RecipePageNavBarView.dart';
import 'package:provider/provider.dart';
import 'ViewModel/image_picker_viewmodel.dart';
import 'View/CameraView.dart';
import 'View/journal_page.dart';
import 'ViewModel/journal_view_model.dart';

void main() async {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      // Add JournalViewModel here, so it's available app-wide
      create: (context) => JournalViewModel(),
      child: ChangeNotifierProvider(
        create: (context) => ImagePickerViewModel(),
        child: const MaterialApp(
          debugShowCheckedModeBanner: false,
          home: FirebaseDbFutureBuilder(homePage: AuthView(nextPage: HomePage())),
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});


  @override
  Widget build(BuildContext context) {
    return PageChangecontrollerView();
  }
}


class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
}
class _ProfilePageState extends State<ProfilePage> {

  String? Name;
  String? profilePictureUrl;
  bool isLoading = true;
  final TextEditingController _urlController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();


  @override
  void initState() {
    super.initState();
    _fetchProfilePicture();
    _fetchName();
  }

  @override
  void dispose() {
    _urlController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _fetchProfilePicture() async {
    try {
      var user = await FirebaseUserDatabase().getCurrentUser();
      final String url = await user.getProfileImageUrl();
      setState(() {
        profilePictureUrl = url;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _fetchName() async {
    try {
      var user = await FirebaseUserDatabase().getCurrentUser();
      final String name = await user.getName();
      setState(() {
        Name = name;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _updateProfilePicture(String newUrl) async {
    try {
      setState(() {
        isLoading = true;
      });
      var user = await FirebaseUserDatabase().getCurrentUser();
      user.setProfileImageUrl(newUrl);
      setState(() {
        profilePictureUrl = newUrl;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _updateName(String newName) async {
    try {
      setState(() {
        isLoading = true;
      });
      var user = await FirebaseUserDatabase().getCurrentUser();
      user.setName(newName);
      setState(() {
        Name = newName;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  void _editProfilePicture() {
    _urlController.text = profilePictureUrl ?? '';
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Edit Profile Picture'),
          content: TextField(
            controller: _urlController,
            decoration: InputDecoration(
              labelText: 'Image URL',
              suffixIcon: IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _urlController.clear();
                },
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog.
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                final newUrl = _urlController.text;
                if (newUrl.isNotEmpty) {
                  _updateProfilePicture(newUrl); // Update profile picture URL in the database.
                }
                Navigator.of(context).pop();
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  void _editName() {
    _nameController.text = Name ?? '';
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Edit Name'),
          content: TextField(
            controller: _nameController,
            decoration: InputDecoration(
              labelText: 'Username',
              suffixIcon: IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _nameController.clear();
                },
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog.
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                final newName = _nameController.text;
                if (newName.isNotEmpty) {
                  _updateName(newName); // Update profile picture URL in the database.
                }
                Navigator.of(context).pop();
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              SizedBox(height: 60,),
              Center(
                child: isLoading
                    ? const CircularProgressIndicator()
                    : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ClipOval(
                      child: Image.network(
                        profilePictureUrl ?? 'https://icon-library.com/images/profile-png-icon/profile-png-icon-1.jpg',
                        width: 120,
                        height: 120,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.error,
                            size: 120,
                          );
                        },
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) {
                            return child;
                          }
                          return const CircularProgressIndicator();
                        },
                      ),
                    ),
                    Center(
                        child: Text(
                          '$Name'
                        )
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _editProfilePicture,
                      child: const Text('Edit Profile Picture'),
                    ),
                    ElevatedButton(
                      onPressed: _editName,
                      child: const Text('Edit Name'),
                    )
                  ],
                ),
              ),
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

                // Navigate to the CameraPage
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CameraView()), // Make sure to use the CameraView widget
                );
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

