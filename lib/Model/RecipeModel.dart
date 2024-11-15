import 'dart:ffi';

class Recipe {

  String id;
  String name;

  bool isFavorite = false;
  String category;
  String instructions;

  String mealPicture;
  String youtubeLink;

  var ingredients = <String>[];
  var measurements = <String>[];

  Recipe({required this.id, required this.name, this.isFavorite = false,
          required this.category, required this.instructions, required this.mealPicture,
          required this.youtubeLink
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe (
    id: json['idMeal'],
    name: json['strMeal'],
    category: json['strCategory'],
    instructions: json['strInstructions'],

    mealPicture: json['strMealThumb'],
    youtubeLink: json['strYoutube'],
    );
  }

  void GetIngredientList(Map<String, dynamic> json) {
    var list = <String>[];
    for(int i = 1; i <= 20; i++) {
        // concat i to end of strIngedient, idk if that's how this works in dart.
        String? curIngredient = json['strIngredient$i'];

        // Add ingredient to the list if it's not empty.
        if(curIngredient != null && curIngredient != '') {
            list.add(curIngredient);
        }
    }
    ingredients = list;
  }

  void GetMeasurementsList(Map<String, dynamic> json) {
    var list = <String>[];
    for(int i = 1; i <= 20; i++) {
        // concat i to end of strIngedient, idk if that's how this works in dart.
        String? curIngredient = json['strMeasure$i'];

        // Add ingredient to the list if it's not empty.
        if(curIngredient != null && curIngredient != '') {
            list.add(curIngredient);
        }
    }
    measurements = list;
  }
}

