import 'package:flutter/material.dart';
import 'package:hot_dogs/Model/RecipeModel.dart';
import 'package:hot_dogs/ViewModel/RecipeViewModel.dart';


class RecipePage extends StatefulWidget {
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
    _recipes = await fetchRecipes() as List<Recipe>;
  }

  @override
  Widget build(BuildContext context) {

     //  fetchRecipes().then((value) {
     //      _recipes.addAll(value);
     // });

    //_recipes = fetchRecipes() as List<Recipe>;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipes'),
      ),
      body:
        ListView.builder(
        itemBuilder: (context, index) {
          return Card (
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: <Widget>[
                  //Text(_recipes[index].name.toString())
                  //Text(_recipes[index].id.toString()),
                  Text("Recipe title"),
                  Text("Recipe subtitle"),
                ],
              ),
            ),
          );
        },
        itemCount: /*_recipes.length*/ 35,
      ),
    );
  }
}

