import 'package:flutter/material.dart';
import '../Model/RecipeModel.dart';
import '../ViewModel/FirebaseRecipeDatabase.dart';
import '../ViewModel/RecipeViewModel.dart';

class RecipePageView extends StatefulWidget {
  @override
  RecipePageState createState() => RecipePageState();
}

class RecipePageState extends State<RecipePageView> {
  List<Recipe> recipes = []; // Initialize an empty list for recipes
  final String userId = '0000';

  @override
  void initState() {
    super.initState();
    fetchRecipes(); // Fetch recipes when the page initializes
  }

  // Fetch recipes from Firebase using FirebaseRecipeDatabase
  Future<void> fetchRecipes() async {
    try {
      final db = FirebaseRecipeDatabase();
      final List<Recipe> fetchedRecipes = await db.getAllRecipes(); // Fetch recipes from Firebase
      setState(() {
        recipes = fetchedRecipes; // Update the recipes list with the fetched data
      });
    } catch (error) {
      print("Error fetching recipes: $error");
      //  display an error message to the user
    }
  }

  // Toggle the favorite status of a recipe.
  void _toggleFavorite(Recipe recipe) async {
    setState(() {
      recipe.isFavorite = !recipe.isFavorite;
    });
    await toggleFavoriteStatus(recipe, userId); // save favorite status
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipes'),
      ),
      body: recipes.isEmpty
          ? Center(child: CircularProgressIndicator()) //  loading spinner while fetching
          : ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          final recipe = recipes[index];
          return Card(
            child: ListTile(
              title: Text(recipe.name), // Display the real recipe name
              trailing: IconButton(
                icon: Icon(
                  recipe.isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: recipe.isFavorite ? Colors.red : Colors.grey,
                ),
                onPressed: () => _toggleFavorite(recipe),
              ),
            ),
          );
        },
      ),
    );
  }
}
