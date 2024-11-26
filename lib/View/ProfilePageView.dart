import 'package:flutter/material.dart';
import 'package:hot_dogs/ViewModel/FirebaseRecipeDatabase.dart';
import 'package:hot_dogs/Model/RecipeModel.dart';
import 'package:hot_dogs/Model/FirebaseUserDatabase.dart';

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
  List<Recipe> favoriteRecipes = [];
  final String userId = '0000';

  @override
  void initState() {
    super.initState();
    _fetchProfilePicture();
    _fetchName();
    loadFavoriteRecipes();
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

  Future<void> loadFavoriteRecipes() async {
    final db = FirebaseRecipeDatabase();
    final favorites = await db.getFavoriteRecipes(userId);
    setState(() {
      favoriteRecipes = favorites;
    });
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
              // ListView.builder(
              //   itemCount: favoriteRecipes.length,
              //   itemBuilder: (context, index) {
              //     final recipe = favoriteRecipes[index];
              //     return ListTile(
              //       title: Text(recipe.name),
              //       leading: Icon(Icons.favorite, color: Colors.red),
              //     );
              //   },
              // ),
            ],
          ),
        ),
      ),
    );
  }
}


// class ProfilePage extends StatefulWidget {
//   @override
//   _ProfilePageState createState() => _ProfilePageState();
// }
//
// class _ProfilePageState extends State<ProfilePage> {
//   List<Recipe> favoriteRecipes = [];
//   final String userId = '0000';
//
//   @override
//   void initState() {
//     super.initState();
//     loadFavoriteRecipes();
//   }
//
//   Future<void> loadFavoriteRecipes() async {
//     final db = FirebaseRecipeDatabase();
//     final favorites = await db.getFavoriteRecipes(userId);
//     setState(() {
//       favoriteRecipes = favorites;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Profile'),
//       ),
//       body: ListView.builder(
//         itemCount: favoriteRecipes.length,
//         itemBuilder: (context, index) {
//           final recipe = favoriteRecipes[index];
//           return ListTile(
//             title: Text(recipe.name),
//             leading: Icon(Icons.favorite, color: Colors.red),
//           );
//         },
//       ),
//     );
//   }
// }
