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
  List<Recipe> _recipes = []; // Initialize an empty list for recipes
  final String userId = '0000';

  @override
  void initState() {
    super.initState();
    fetchRecipes(); // Fetch recipes when the page initializes
  }

  void searchRecipes(String? searchTerm) async {
    if (searchTerm != null) {
      var recipe;
      if (searchTerm.length > 1 || searchTerm.length == 0) {
        recipe = await ApiSearchModel().apiSearch(
            ApiSearchType.ByKeyword, searchTerm, null, null);
      }
      else {
        recipe = await ApiSearchModel().apiSearch(
            ApiSearchType.ByLetter, null, searchTerm, null);
      }
      setState(() {
        _recipes = recipe;
      });
    }
    else {
      return;
    }
  }

  // Fetch recipes from Firebase using FirebaseRecipeDatabase
  void fetchRecipes() async {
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

    var recipes = await ApiSearchModel().apiSearch(ApiSearchType.ByLetter, null, 'b', null);

    setState(() {
      _recipes = recipes;
    });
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
        child: ListView(
          children: [
            searchBarWidget(),
            recipeListViewWidget()
          ]
        ),
      ),
    );
  }

  Widget searchBarWidget() {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width * .9,
      child: TextField(
        onSubmitted: (value) {
          searchRecipes(value);
        },
        decoration: const InputDecoration(
          border: OutlineInputBorder(),
          hintText: "Search..."
        ),
      ),
    );
  }

  Widget recipeListViewWidget() {
    if (_recipes.isNotEmpty) {
      return SizedBox(
        height: MediaQuery.sizeOf(context).height * .8,
        width: MediaQuery.sizeOf(context).width,
        child: ListView.builder(
        shrinkWrap: true,
        itemCount: _recipes.length,
        itemBuilder: (context, index) {
          final data = _recipes[index];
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
        )
      );
    }
    else {
      return const Center (
        child: CircularProgressIndicator(),
      );
    }
  }
}
