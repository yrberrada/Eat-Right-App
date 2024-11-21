import 'package:hot_dogs/Model/IUserDatabaseAccessor.dart';
import 'package:hot_dogs/Model/UserModel.dart' as UserModel;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseUserDatabase implements IUserDatabaseAccessor {
  final _authReference = FirebaseAuth.instance;
  final _databaseReference = FirebaseFirestore.instance.collection('user');

  Future<UserModel.User> _getUserFromFbUserImpl(final firebaseUser) {
    final dbUser = _databaseReference.doc(firebaseUser.uid).get();
  }

  Future<UserModel.User> createUser(String name, String email) async {
    throw 'FirebaseUserDatabase does not implement createUser';
  }

  Future<void> updateUser(UserModel.User data) async {

  }

  Future<UserModel.User> getCurrentUser() async {
    final firebaseUser = _authReference.currentUser;
    firebaseUser.
  }

  Future<UserModel.User> getUser(String id) async {
  }

  Future<List<UserModel.User>> searchUserByName(String name) async {

  }
}
