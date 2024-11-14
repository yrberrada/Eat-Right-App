import 'FirebaseRecipeDatabase.dart';

import '../Model/RecipeModel.dart';


Future<void> toggleFavoriteStatus(Recipe recipe, String userId) async {
  FirebaseRecipeDatabase db = FirebaseRecipeDatabase();
  if (recipe.isFavorite) {
    await db.removeFavoriteRecipe(userId, recipe.id);
  } else {
    await db.addFavoriteRecipe(userId, recipe.id);
  }
  recipe.isFavorite = !recipe.isFavorite;
}
