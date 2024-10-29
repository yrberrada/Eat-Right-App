import 'package:flutter/material.dart';
import 'package:hot_dogs/ViewModel/RecipeViewModel.dart';


class RecipePage extends StatelessWidget {
  const RecipePage({super.key});

  static String routeName = 'Recipe_Page';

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
                  Text("A Recipe!"),
                  Text("Recipe Sub Text"),
                ],
              ),
            ),
          );
        },
        itemCount: 35,
      ),
    );
  }
}

