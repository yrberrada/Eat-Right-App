import 'package:hot_dogs/Model/IRecipeDatabaseAccessor.dart';
import 'package:hot_dogs/Model/RecipeModel.dart';
import 'package:hot_dogs/Model/InvalidDatabaseIdException.dart';

class MultiRecipeDatabase implements IRecipeDatabaseAccessor {
  List<IRecipeDatabaseAccessor> _accessors;
  int _createIndex;

  IRecipeDatabaseAccessor _findAccessorById(String id) {
    for(final accessor in _accessors) {
      if(accessor.isIdValid(id)) {
        return accessor;
      }
    }
    throw InvalidDatabaseIdException();
  }

  MultiRecipeDatabase(this._accessors, this._createIndex);

  Future<String> createRecipe() async {
    return _accessors[_createIndex].createRecipe();
  }

  bool isIdValid(String id) {
    for(final accessor in _accessors) {
      if(accessor.isIdValid(id)) {
        return true;
      }
    }
    return false;
  }

  Future<bool> doesIdExist(String id) {
    var accessor = this._findAccessorById(id);
    return accessor.doesIdExist(id);
  }

  Future<void> updateRecipe(Recipe data) {
    var accessor = this._findAccessorById(data.id);
    return accessor.updateRecipe(data);
  }

  Future<Recipe> getRecipe(String id) {
    var accessor = this._findAccessorById(id);
    return accessor.getRecipe(id);
  }

  Future<List<Recipe>> searchRecipeByName(String name, int N) async {
    int curIndex = 0;
    List<Recipe> recipes = [];
    while(curIndex < _accessors.length && N != 0) {
      /* Get as many recipes as we can from the current accessor. */
      final newRecipes = await _accessors[curIndex++].searchRecipeByName(name, N);

      /* Add new recipes to the list and update N. */
      recipes += newRecipes;
      N -= newRecipes.length;
    }

    return recipes;
  }

  Future<List<Recipe>> searchRecipeByFirstLetter(String letter, int N) async {
    int curIndex = 0;
    List<Recipe> recipes = [];
    while(curIndex < _accessors.length && N != 0) {
      /* Get as many recipes as we can from the current accessor. */
      final newRecipes = await _accessors[curIndex++].searchRecipeByFirstLetter(letter, N);

      /* Add new recipes to the list and update N. */
      recipes += newRecipes;
      N -= newRecipes.length;
    }

    return recipes;
  }
}
