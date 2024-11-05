class Recipe {
  String id;
  String name;
  bool isFavorite; // track favorite status

  Recipe({required this.id, required this.name, this.isFavorite = false});

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['idMeal'],
      name: json['strMeal'],
      isFavorite: false, //default not favorite
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idMeal': id,
      'strMeal': name,
      'isFavorite': isFavorite, // send favorite status to API
    };
  }
}
//
//