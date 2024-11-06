import 'package:flutter/material.dart';
import 'package:hot_dogs/Model/RecipeModel.dart';
import 'package:hot_dogs/ViewModel/RecipeViewModel.dart';


class RecipePageView extends StatefulWidget {
  @override
  RecipePageState createState() => RecipePageState();
}

class RecipePageState extends State<RecipePageView> {

  static String routeName = 'Recipe_Page';

  @override
  void initState() {
    super.initState();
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
      body: SafeArea(
        child: FutureBuilder(
          future: fetchRecipes(),
          builder: (BuildContext context, AsyncSnapshot snapshot) {
            if (snapshot.connectionState == ConnectionState.done) {
              if (snapshot.hasData) {
            return ListView.builder(
              shrinkWrap: true,
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final data = snapshot.data![index];
                return Card (
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: <Widget>[
                        //Text(_recipes[index].name.toString()),
                        //Text(_recipes[index].id.toString()),
                        Text(data.toString()),
                        IconButton(
                          icon: Icon(
                            data.isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: data.recipe.isFavorite ? Colors.red : Colors.grey,
                        ),
                        onPressed: () => _toggleFavorite(data),
                      ),
                      ],
                    ),
                  ),
                );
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
