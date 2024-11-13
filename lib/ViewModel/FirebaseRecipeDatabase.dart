import 'package:firebase_database/firebase_database.dart';
import '../Model/RecipeModel.dart';

class FirebaseRecipeDatabase {
  // Access the userFavorites node in the Firebase Realtime Database
  final DatabaseReference _userFavoritesRef = FirebaseDatabase.instance.ref().child('userFavorites');

  // created method to add a recipe to the user's favorites
  Future<void> addFavoriteRecipe(String userId, String recipeId) async {
    await _userFavoritesRef.child(userId).child(recipeId).set(true);
  }

  // method to remove a recipe from the user's favorites
  Future<void> removeFavoriteRecipe(String userId, String recipeId) async {
    await _userFavoritesRef.child(userId).child(recipeId).remove();
  }

  // Method to retrieve the list of favorite recipes for a user
  Future<List<Recipe>> getFavoriteRecipes(String userId) async {
    final snapshot = await _userFavoritesRef.child(userId).get();
    if (snapshot.exists && snapshot.value != null) {
      final Map<String, dynamic> recipeIds = Map<String, dynamic>.from(snapshot.value as Map);
      return recipeIds.keys.map((id) => Recipe(id: id, name: '0000', category: '', instructions: '', mealPicture: '', youtubeLink: '')).toList();
    }
    return [];
  }

  // this will fetch all recipes from the 'recipes' node in Firebase
  Future<List<Recipe>> getAllRecipes() async {
    final snapshot = await FirebaseDatabase.instance.ref().child('recipes').get();
    if (snapshot.exists && snapshot.value != null) {
      final recipesMap = Map<String, dynamic>.from(snapshot.value as Map);
      print("Fetched recipes: ${recipesMap.length} items");
      return recipesMap.values.map((data) => Recipe.fromJson(data)).toList();
    }
    print("No recipes found");
    return [];
  }
}
