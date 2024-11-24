enum UserType {
  Email,
  Google,
}

class User {
  String id;
  UserType type;
  String name;
  String email;
  String profileImageUrl;
  List<String> favoriteRecipeIds; // Stores IDs of favorite recipes

  User({required this.id,
    required this.type,
    required this.name,
    required this.email,
    required this.profileImageUrl,
    required this.favoriteRecipeIds});
}
