import 'package:hot_dogs/Model/IRecipeDatabaseAccessor.dart';
import 'package:hot_dogs/Model/RecipeModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseRecipeDatabase extends IRecipeDatabaseAccessor {
  final _databaseReference = FirebaseFirestore.instance.collection('recipes');
  static const _idPrefix = 'firestoreR_';

  String _addIdPrefix(String id) {
    return _idPrefix + id;
  }

  String _trimIdPrefix(String id) {
    return id.substring(_idPrefix.length);
  }

  bool _hasIdPrefix(String id) {
    return id.startsWith(_idPrefix);
  }

  Recipe _documentToRecipe(var document) {
    return Recipe(
      id: document.id,
      name: document['name'],
      category: document['category'],
      instructions: document['instructions'],
      mealPicture: document['mealPictureUrl'],
      youtubeLink: document['youtubeLink'],
      // ingredients: document['ingredients'],
      // measurements: document['measurements']
    );
  }

  Future<String> createRecipe() async {
    var newDoc = await _databaseReference.add({});
    return _idPrefix + newDoc.id;
  }

  bool isIdValid(String id) {
    return _hasIdPrefix(id);
  }

  Future<bool> doesIdExist(String id) async {
    /* Immediately check if this ID is valid. */
    if(!isIdValid(id)) {
      return false;
    }

    /* Trim the prefix. */
    final trimmed = _trimIdPrefix(id);

    /* Check if this ID exists. */
    return await _databaseReference.doc(trimmed).get().then((snapshot) {
      return snapshot.exists;
    });
  }

  Future<void> updateRecipe(Recipe data) async {
    _databaseReference.doc(data.id).update({
      'name': data.name,
      'category': data.category,
      'instructions': data.instructions,
      'mealPictureUrl': data.mealPicture,
      'youtubeLink': data.youtubeLink,
      // 'ingredients': data.ingredients, // TODO: Uncomment when Recipe uses a list for this.
      // 'measurements': data.measurements, // TODO: ^
    });
  }

  Future<Recipe> getRecipe(String id) async {
    /* Make sure this ID is valid. */
    if(!isIdValid(id)) {

    }

    return _documentToRecipe(await _databaseReference.doc(id).get());
  }

  Future<List<Recipe>> searchRecipeByName(String name, int N) async {
    final col = await _databaseReference.get();

    List<Recipe> list = [];
    col.docs.forEach((QueryDocumentSnapshot snap) {
      String curName = snap['name'];
      if(curName.contains(name) && list.length < N) {
        list.add(_documentToRecipe(snap));
      }
    });

    return list;
  }

  Future<List<Recipe>> searchRecipeByFirstLetter(String letter, int N) async {
    final col = await _databaseReference.get();

    List<Recipe> list = [];
    col.docs.forEach((QueryDocumentSnapshot snap) {
      String curName = snap['name'];
      if(curName.startsWith(letter) && list.length < N) {
        list.add(_documentToRecipe(snap));
      }
    });

    return list;
  }
}
