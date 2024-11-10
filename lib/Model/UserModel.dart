class User {
  String? id;
  String? name;
  String? email;
  String? profileImageUrl; // do we want this?
  List<String>? favoriteRecipeIds;

  User(this.id, this.name, this.email, this.profileImageUrl, this.favoriteRecipeIds);
}
