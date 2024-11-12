import 'package:flutter/material.dart';
import 'package:hot_dogs/ViewModel/RecipeViewModel.dart';

class RecipePage extends StatefulWidget {
  const RecipePage({super.key});

  @override
  _RecipePageState createState() => _RecipePageState();
}

class _RecipePageState extends State<RecipePage> {
  // this will be used to store IDs of favorited recipes
  final Set<int> _favoriteRecipes = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipes'),
      ),
      body: ListView.builder(
        itemCount: 35, // placeholder
        itemBuilder: (context, index) {
          // example recipe ID
          int recipeId = index;

          return Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Recipe $recipeId"),
                      const Text("Recipe Sub Text"),
                    ],
                  ),
                  IconButton(
                    icon: Icon(
                      _favoriteRecipes.contains(recipeId)
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: _favoriteRecipes.contains(recipeId)
                          ? Colors.red
                          : Colors.grey,
                    ),
                    onPressed: () {
                      setState(() {
                        if (_favoriteRecipes.contains(recipeId)) {
                          _favoriteRecipes.remove(recipeId);
                        } else {
                          _favoriteRecipes.add(recipeId);
                        }
                      });
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
//