import 'dart:convert';
import 'dart:io';

import 'package:hot_dogs/Model/ApiSearchTypesModel.dart';
import 'package:hot_dogs/Model/ApiStringBuilderModel.dart';
import 'package:hot_dogs/Model/RecipeModel.dart';

import 'package:http/http.dart' as http;

class ApiSearchModel {

  final ApiStringBuilderModel _stringBuilderModel = ApiStringBuilderModel();

  Future apiGetCall(String searchString) async {
    //Vars for get request
    var httpPackageURL = Uri.parse(searchString);
    Map<String, String> headers = {'Content-Type': 'application/json'};
    var httpResponsePackage = await http.get(httpPackageURL, headers: headers);

    //Retry request if a server error
    if (httpResponsePackage.statusCode == 408 || httpResponsePackage.statusCode == 429 || httpResponsePackage.statusCode == 500) {
      await Future.delayed(const Duration(seconds: 1), () async {
        httpResponsePackage = await http.get(httpPackageURL, headers: headers);
      });
    }
    //Throw error if there is a problem
    if (httpResponsePackage.statusCode != 200) {
      throw "Web Request Failed To Call MealAPI";
    }
    return httpResponsePackage;
  }

  Future freeMealDbRecipeParse(var package) async {
    var recipesToReturn = <Recipe>[];
    var myJson = json.decode(package.body);
    var recipeJson = myJson['meals'];

    for(var recipe in recipeJson) {
      recipesToReturn.add(Recipe.fromJson(recipe));
      recipesToReturn.last.GetIngredientList(recipe);
      recipesToReturn.last.GetMeasurementsList(recipe);
    }
    return recipesToReturn;
  }

  Future apiSearch(ApiSearchType searchType, String? keyword, String? letter, int? id) async {

    if (keyword == null && letter == null && id == null) throw 'NullRejectionException';

    var httpResponsePackage;

    //Get Request URL
    if (keyword != null && searchType == ApiSearchType.ByKeyword) {
      httpResponsePackage = await apiGetCall(_stringBuilderModel.keywordSearch(keyword));

    }
    else if (letter != null && searchType == ApiSearchType.ByLetter) {
      httpResponsePackage = await apiGetCall(_stringBuilderModel.letterSearch(letter));
    }
    else if (id != null && searchType == ApiSearchType.ByID) {
      httpResponsePackage = await apiGetCall(_stringBuilderModel.idSearch(id));
    }

    //Decode Json and parse
    return await freeMealDbRecipeParse(httpResponsePackage);
  }
}
