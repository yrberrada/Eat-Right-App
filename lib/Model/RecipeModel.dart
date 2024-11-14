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

  String? ingredient1;
  String? ingredient2;
  String? ingredient3;
  String? ingredient4;
  String? ingredient5;
  String? ingredient6;
  String? ingredient7;
  String? ingredient8;
  String? ingredient9;
  String? ingredient10;
  String? ingredient11;
  String? ingredient12;
  String? ingredient13;
  String? ingredient14;
  String? ingredient15;
  String? ingredient16;
  String? ingredient17;
  String? ingredient18;
  String? ingredient19;
  String? ingredient20;

  Recipe({required this.id, required this.name, required this.category, required this.instructions, required this.mealPicture, required this.youtubeLink, this.isFavorite = false});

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
        var curIngredient = json['strIngredient$i'];

        // Add ingredient to the list if it's not empty.
        if(curIngredient != '') {
            list.add(curIngredient);
        }
    }
    ingredients = list;
  }

  void GetMeasurementsList(Map<String, dynamic> json) {
    var list = <String>[];
    for(int i = 1; i <= 20; i++) {
        // concat i to end of strIngedient, idk if that's how this works in dart.
        var curIngredient = json['strMeasure$i'];

        // Add ingredient to the list if it's not empty.
        if(curIngredient != '') {
            list.add(curIngredient);
        }
    }
    measurements = list;
  }
}

