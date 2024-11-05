import 'package:flutter/material.dart';
import 'package:hot_dogs/Model/RecipeModel.dart';
import 'package:hot_dogs/ViewModel/RecipeViewModel.dart';

class RecipePage extends StatefulWidget {
  const RecipePage({super.key});

  @override
  RecipePageState createState() => RecipePageState();
}

class RecipePageState extends State<RecipePage> {
  static String routeName = 'Recipe_Page';
  List<Recipe> _recipes = List.empty(growable: true);

  @override
  void initState() {
    super.initState();
    _getData();
  }

  void _getData() async {
    _recipes = await fetchRecipes();
    setState(() {}); // Refresh  UI after data fetch
  }

  void _toggleFavorite(Recipe recipe) {
    setState(() {
      recipe.isFavorite = !recipe.isFavorite;
    });
    toggleFavoriteStatus(recipe); //  call API to save status
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipes'),
      ),
      body: ListView.builder(
        itemBuilder: (context, index) {
          final recipe = _recipes[index];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(recipe.name, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      Text("Recipe subtitle"),
                    ],
                  ),
                  IconButton(
                    icon: Icon(
                      recipe.isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: recipe.isFavorite ? Colors.red : Colors.grey,
                    ),
                    onPressed: () => _toggleFavorite(recipe),
                  ),
                ],
              ),
            ),
          );
        },
        itemCount: _recipes.length,
      ),
    );
  }
}
//
//