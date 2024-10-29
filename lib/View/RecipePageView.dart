import 'package:flutter/material.dart';
import 'package:hot_dogs/Model/RecipeModel.dart';
import 'package:hot_dogs/ViewModel/RecipeViewModel.dart';


class RecipePage extends StatelessWidget {

  RecipePage({super.key});

  static String routeName = 'Recipe_Page';

  List<Recipe> _recipes = List<Recipe>.empty();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipes'),
      ),
      body: ListView.builder(
        itemBuilder: (context, index) {
          return Card (
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: <Widget>[
                  Text(_recipes[index].name.toString()),
                  Text(_recipes[index].id.toString()),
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

