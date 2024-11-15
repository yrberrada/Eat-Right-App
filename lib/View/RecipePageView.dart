import 'package:flutter/material.dart';
import 'package:hot_dogs/Model/ApiSearchModel.dart';
import 'package:hot_dogs/Model/ApiSearchTypesModel.dart';
import 'package:hot_dogs/Model/RecipeModel.dart';
import 'package:hot_dogs/ViewModel/RecipeViewModel.dart';

import 'package:hot_dogs/View/RecipeListCardView.dart';
import 'package:hot_dogs/ViewModel/FirebaseRecipeDatabase.dart';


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
    // try {
    //   final db = FirebaseRecipeDatabase();
    //   final List<Recipe> fetchedRecipes = await db.getAllRecipes(); // Fetch recipes from Firebase
    //   setState(() {
    //     recipes = fetchedRecipes; // Update the recipes list with the fetched data
    //   });
    // } catch (error) {
    //   print("Error fetching recipes: $error");
    //   //  display an error message to the user
    // }
    recipes = await ApiSearchModel().apiSearch(ApiSearchType.ByLetter, null, 'b', null);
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
      body: SafeArea(
        child: FutureBuilder(
          future: ApiSearchModel().apiSearch(ApiSearchType.ByLetter, null, "b", null),
          builder: (BuildContext context, AsyncSnapshot snapshot) {
            if (snapshot.connectionState == ConnectionState.done) {
              if (snapshot.hasData) {
            return ListView.builder(
              shrinkWrap: true,
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final data = snapshot.data![index];
                return RecipeCard(recipe: data);
                // return Card (
                //   child: Padding(
                //     padding: const EdgeInsets.all(16.0),
                //     child: Column(
                //       children: <Widget>[
                //         Text(data.name),
                //         Text(data.id),
                //         IconButton(onPressed: () => _toggleFavorite(data), icon: Icon(
                //                 data.isFavorite ? Icons.favorite : Icons.favorite_border,
                //                 color: data.isFavorite ? Colors.red : Colors.grey,
                //               ))
                //             ],
                //           ),
                //         ),
                //       );
                    },
                  );
                }
              }
              else if (snapshot.hasError) {
                return Center(
                  child: Text('${snapshot.error}'),
                );
              }
              return const Center (
                child: CircularProgressIndicator(),
              );
            }),
      ),
    );
  }
}
