import 'dart:convert';
import 'package:http/http.dart' as http;
import '../Model/RecipeModel.dart';

Future<void> toggleFavoriteStatus(Recipe recipe) async {
  // this will be used to send the favorite status to an API
  recipe.isFavorite = !recipe.isFavorite;
}

void callAPI() async {

  final httpPackageURL = Uri.parse("https://www.themealdb.com/api/json/v1/1/search.php?s=Arrabiata");
  final httpResponsePackage = await http.get(httpPackageURL);

  if (httpResponsePackage.statusCode != 200) {
    print("Web Request Failed");
    return;
  }

  print(httpResponsePackage.body);

}

Future<List> fetchRecipes() async {

  var httpPackageURL = Uri.parse("https://www.themealdb.com/api/json/v1/1/search.php?f=b");
  Map<String, String> headers = {'Content-Type': 'application/json'};
  var httpResponsePackage = await http.get(httpPackageURL, headers: headers);

  var recipes1 = <Recipe>[];
  var recipes = <Recipe>[];

  var response = httpResponsePackage.body;

  if (httpResponsePackage.statusCode != 200) {
    print("Web Request Failed");
    return recipes1;
  }

  var jsons = json.decode(response);
  var recipesJson = jsons['meals'];
  //return recipesJson.map((recipe) => new Recipe.fromJson(recipe)).toList();
  for (var recipeJson in recipesJson) {
    recipes.add(Recipe.fromJson(recipeJson));
  }
  return recipes;
}