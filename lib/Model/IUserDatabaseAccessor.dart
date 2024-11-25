import 'UserModel.dart';

abstract class IUserDatabaseAccessor {
  // Create a new user.
  // Is this applicable or will auth automatically do this?
  Future<User> createUser(String name, String email);

  // Attempt to update a user by ID.
  // If this database is read-only or id does not exist, this should throw a relevant exception.
  Future<void> updateUser(User data);

  // Attempt to find a user by ID.
  // If no user with this ID exists, this should throw a relevant exception.
  Future<User> getUser(String id);

  // Return the name of the user with the given id
  Future<String> getUsername(String id);

  // Return the profile picture url of the user with the given id
  Future<String> getProfilePic(String id);

  // Search for users by name.
  // If no users are found, this should return an empty list.
  Future<List<User>> searchUserByName(String name);

}

