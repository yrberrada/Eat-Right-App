import 'package:flutter/material.dart';
import 'package:hot_dogs/ViewModel/FirebaseRecipeDatabase.dart';
import 'package:hot_dogs/Model/RecipeModel.dart';

class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  List<Recipe> favoriteRecipes = [];
  final String userId = '0000';

  @override
  void initState() {
    super.initState();
    loadFavoriteRecipes();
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
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: ListView.builder(
        itemCount: favoriteRecipes.length,
        itemBuilder: (context, index) {
          final recipe = favoriteRecipes[index];
          return ListTile(
            title: Text(recipe.name),
            leading: Icon(Icons.favorite, color: Colors.red),
          );
        },
      ),
    );
  }
}
