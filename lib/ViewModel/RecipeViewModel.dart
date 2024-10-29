import 'dart:convert';

import 'package:http/http.dart' as http;

import '../Model/RecipeModel.dart';

void callAPI() async {
  
  final httpPackageURL = Uri.parse("https://www.themealdb.com/api/json/v1/1/search.php?s=Arrabiata");
  final httpResponsePackage = await http.get(httpPackageURL);
  
  if (httpResponsePackage.statusCode != 200) {
    print("Web Request Failed");
    return;
  }

  print(httpResponsePackage.body);

}

Future fetchRecipes() async {

  var httpPackageURL = Uri.parse("https://www.themealdb.com/api/json/v1/1/search.php?f=b");
  var httpResponsePackage = await http.get(httpPackageURL);

  var recipes = List<Recipe>.empty();

  if (httpResponsePackage.statusCode != 200) {
    print("Web Request Failed");
    return;
  }

  var recipesJson = json.decode(httpResponsePackage.body);
  for (var recipeJson in recipesJson) {
    recipes.add(Recipe.fromJson(recipeJson));
  }
  return recipes;
}