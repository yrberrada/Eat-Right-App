import 'Model/UserModel.dart';

abstract class IUserDatabaseAccessor {
  // Create a new user.
  // Is this applicable or will auth automatically do this?
  User createUser();

  // Attempt to update a user by ID.
  // If this database is read-only or id does not exist, this should throw a relevant exception.
  void updateUser(User data);

  // Attempt to find a user by ID.
  // If no user with this ID exists, this should throw a relevant exception.
  User getUser(String id);

  // Search for users by name.
  // If no users are found, this should return an empty list.
  List<User> searchUserByName(String name);
}
