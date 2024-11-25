enum UserType {
  Email,
  Google,
}

abstract class IUser {
  Future<String> getId();

  Future<UserType> getType();

  Future<String> getName();
  Future setName(String newName);

  Future<String> getEmail();
  Future setEmail(String newEmail);

  Future<String> getProfileImageUrl();
  Future setProfileImageUrl(String newUrl);

  Future<List<String>> getFavoriteRecipeIds();
  Future setFavoriteRecipeIds(List<String> newFavorites);
}
