import 'RecipeModel.dart';

abstract class IRecipeDatabaseAccessor {
  // Create a new recipe entry.
  // Returns the ID number of the new recipe entry.
  // If this is a read-only database, this should throw a relevant exception.
  Future<String> createRecipe();

  // Returns whether the provided ID is valid for this database.
  bool isIdValid(String id);

  Future<bool> doesIdExist(String id);

  // Attempts to update a recipe by ID.
  // If this database is read-only or id does not exist, this should throw a relevant exception.
  Future<void> updateRecipe(Recipe data);

  // Attempt to find recipe by ID number.
  // If no recipe with this ID exists, this should throw a relevant exception.
  Future<Recipe> getRecipe(String id);

  // Search for and return N recipes by name.
  // If no recipes are found, this should return an empty list.
  Future<List<Recipe>> searchRecipeByName(String name, int N);

  // Search for an return N recipes by the first character in their name.
  // If no recipes are found, this should return an empty list.
  Future<List<Recipe>> searchRecipeByFirstLetter(String letter, int N);

}



