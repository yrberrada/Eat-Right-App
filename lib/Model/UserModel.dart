class User {
  String id;
  String name;
  String email;
  String profileImageUrl;
  List<String> favoriteRecipeIds; // Stores IDs of favorite recipes

  User(this.id, this.name, this.email, this.profileImageUrl, this.favoriteRecipeIds);
}
