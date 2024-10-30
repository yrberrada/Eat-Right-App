import 'dart:convert';
import 'package:http/http.dart' as http;
import '../Model/RecipeModel.dart';

Future<void> toggleFavoriteStatus(Recipe recipe) async {
  // this will be used to send the favorite status to an API
  recipe.isFavorite = !recipe.isFavorite;
}

Future<List<Recipe>> fetchRecipes() async {
  var httpPackageURL = Uri.parse("https://www.themealdb.com/api/json/v1/1/search.php?f=b");
  Map<String, String> headers = {'Content-Type': 'application/json'};
  var httpResponsePackage = await http.get(httpPackageURL, headers: headers);

  if (httpResponsePackage.statusCode != 200) {
    print("Web Request Failed");
    return [];
  }

  var response = httpResponsePackage.body;
  var jsons = json.decode(response);
  var recipesJson = jsons['meals'];

  List<Recipe> recipes = [];
  for (var recipeJson in recipesJson) {
    recipes.add(Recipe.fromJson(recipeJson));
  }
  return recipes;
}
//