import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hot_dogs/Model/IUser.dart';
import 'package:hot_dogs/Model/RecipeModel.dart';


class FirebaseCurrentUser implements IUser {
  final User _firebaseUser;
  final DocumentReference<Map<String, dynamic>> _firebaseDocument;

  FirebaseCurrentUser(this._firebaseUser, this._firebaseDocument) {
    _firebaseDocument.get().then((snap) {
      if(snap.exists == false) {
        _firebaseDocument.set({
          'init': 1,
          'name': _getNameImpl(),
          'email': _getEmailImpl(),
          'profileImageUrl': _firebaseUser.photoURL,
          'favoriteRecipes': <Recipe>[],
        });
      }
    });
  }

  String _getIdImpl() {
    return _firebaseUser.uid;
  }

  String _getNameImpl() {
    final displayName = _firebaseUser.displayName;

    // If the user has no displayName, fallback to their email.
    if(displayName == null || displayName == '') {
      return _getEmailImpl();
    }

    // Otherwise, return displayName.
    return displayName;
  }

  String _getEmailImpl() {
    final email = _firebaseUser.email;
    if(email == null) {
      throw 'User does not have an email';
    }

    return email;
  }

  Future<String> getId() async {
    return _getIdImpl();
  }

  Future<UserType> getType() async {
    return UserType.Email; // TODO
  }

  Future<String> getName() async {
    return _getNameImpl();
  }

  Future setName(String newName) async {
    // Update display name.
    _firebaseUser.updateDisplayName(newName);

    // Sync new name to database.
    _firebaseDocument.update({
      'name': _firebaseUser.email
    });
  }

  Future<String> getEmail() async {
    return _getEmailImpl();
  }

  Future setEmail(String newEmail) async {
    await _firebaseUser.verifyBeforeUpdateEmail(newEmail);

    // Sync new email to database.
    _firebaseDocument.update({
      'email': _firebaseUser.email
    });
  }

  Future<String> getProfileImageUrl() async {
    final imageUrl = _firebaseUser.photoURL;

    // If the user does not have a profile picture, assign it to the default one.
    if(imageUrl == null) {
      setProfileImageUrl("https://icon-library.com/images/profile-png-icon/profile-png-icon-1.jpg");
      return getProfileImageUrl();
    }

    return imageUrl;
  }
  Future setProfileImageUrl(String newUrl) async {
    // Attempt to update the user's profile image.
    await _firebaseUser.updatePhotoURL(newUrl);

    // Sync new profile image to database.
    _firebaseDocument.update({
      'profileImageUrl': _firebaseUser.photoURL
    });
  }

  Future<List<String>> getFavoriteRecipeIds() async {
    final doc = await _firebaseDocument.get();

    return doc['favoriteRecipes'];
  }
  Future setFavoriteRecipeIds(List<String> newFavorites) async {
    _firebaseDocument.update({
      'favoriteRecipes': newFavorites
    });
  }
}

