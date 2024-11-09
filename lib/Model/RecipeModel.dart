class Recipe {

  String id;
  String name;
  bool isFavorite = false;
  String category;
  String instructions;

  String mealPicture;
  String youtubeLink;

  var ingredients = <String>[];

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

  String? measure1;
  String? measure2;
  String? measure3;
  String? measure4;
  String? measure5;
  String? measure6;
  String? measure7;
  String? measure8;
  String? measure9;
  String? measure10;
  String? measure11;
  String? measure12;
  String? measure13;
  String? measure14;
  String? measure15;
  String? measure16;
  String? measure17;
  String? measure18;
  String? measure19;
  String? measure20;

  Recipe(
      // this.category,
      // this.instructions,
      // this.mealPicture,
      // this.youtubeLink,
      // this.ingredient1,
      // this.ingredient2,
      // this.ingredient3,
      // this.ingredient4,
      // this.ingredient5,
      // this.ingredient6,
      // this.ingredient7,
      // this.ingredient8,
      // this.ingredient9,
      // this.ingredient10,
      // this.ingredient11,
      // this.ingredient12,
      // this.ingredient13,
      // this.ingredient14,
      // this.ingredient15,
      // this.ingredient16,
      // this.ingredient17,
      // this.ingredient18,
      // this.ingredient19,
      // this.ingredient20,
      // this.measure1,
      // this.measure2,
      // this.measure3,
      // this.measure4,
      // this.measure5,
      // this.measure6,
      // this.measure7,
      // this.measure8,
      // this.measure9,
      // this.measure10,
      // this.measure11,
      // this.measure12,
      // this.measure13,
      // this.measure14,
      // this.measure15,
      // this.measure16,
      // this.measure17,
      // this.measure18,
      // this.measure19,
      // this.measure20,
  {required this.id, required this.name, required this.category,
   required this.instructions, required this.mealPicture, required this.youtubeLink,
   });


  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe (
    id: json['idMeal'],
    name: json['strMeal'],
    category: json['strCategory'],
    instructions: json['strInstructions'],

    mealPicture: json['strMealThumb'],
    youtubeLink: json['strYoutube'],
    
    // ingredient1 = json['strIngredient1'];
    // ingredient2 = json['strIngredient2'];
    // ingredient3 = json['strIngredient3'];
    // ingredient4 = json['strIngredient4'];
    // ingredient5 = json['strIngredient5'];
    // ingredient6 = json['strIngredient6'];
    // ingredient7 = json['strIngredient7'];
    // ingredient8 = json['strIngredient8'];
    // ingredient9 = json['strIngredient9'];
    // ingredient10 = json['strIngredient10'];
    // ingredient11 = json['strIngredient11'];
    // ingredient12 = json['strIngredient12'];
    // ingredient13 = json['strIngredient13'];
    // ingredient14 = json['strIngredient14'];
    // ingredient15 = json['strIngredient15'];
    // ingredient16 = json['strIngredient16'];
    // ingredient17 = json['strIngredient17'];
    // ingredient18 = json['strIngredient18'];
    // ingredient19 = json['strIngredient19'];
    // ingredient20 = json['strIngredient20'];
    //
    // measure1 = json['strMeasure1'];
    // measure2 = json['strMeasure2'];
    // measure3 = json['strMeasure3'];
    // measure4 = json['strMeasure4'];
    // measure5 = json['strMeasure5'];
    // measure6 = json['strMeasure6'];
    // measure7 = json['strMeasure7'];
    // measure8 = json['strMeasure8'];
    // measure9 = json['strMeasure9'];
    // measure10 = json['strMeasure10'];
    // measure11 = json['strMeasure11'];
    // measure12 = json['strMeasure12'];
    // measure13 = json['strMeasure13'];
    // measure14 = json['strMeasure14'];
    // measure15 = json['strMeasure15'];
    // measure16 = json['strMeasure16'];
    // measure17 = json['strMeasure17'];
    // measure18 = json['strMeasure18'];
    // measure19 = json['strMeasure19'];
    // measure20 = json['strMeasure20'];
    );
  }
}
