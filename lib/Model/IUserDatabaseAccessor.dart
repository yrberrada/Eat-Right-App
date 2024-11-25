import 'IUser.dart';

abstract class IUserDatabaseAccessor {
  // Attempt to get the current user.
  Future<IUser> getCurrentUser();

  // Attempt to find a user by ID.
  // If no user with this ID exists, this should throw a relevant exception.
  Future<IUser> getUser(String id);

  // Return the profile picture url of the user with the given id
  Future<String> getProfilePic(String id);

  // Search for users by name.
  // If no users are found, this should return an empty list.
  Future<List<IUser>> searchUserByName(String name);

}

