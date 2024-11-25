import 'package:hot_dogs/Model/IUserDatabaseAccessor.dart';
import 'package:hot_dogs/Model/IUser.dart' as UserModel;
import 'package:hot_dogs/Model/FirebaseCurrentUser.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseUserDatabase implements IUserDatabaseAccessor {
  final _authReference = FirebaseAuth.instance;
  final _databaseReference = FirebaseFirestore.instance.collection('user');

  Future<UserModel.IUser> getCurrentUser() async {
    final currentUser = _authReference.currentUser;

    if(currentUser == null) {
      throw 'Invalid user session';
    }

    return FirebaseCurrentUser(currentUser, _databaseReference.doc(currentUser.uid));
  }

  Future<UserModel.IUser> getUser(String id) async {
    throw 'Not Implemented';
  }

  Future<String> getProfilePic(String id) async {
    throw 'Not Implemented';
  }

  Future<List<UserModel.IUser>> searchUserByName(String name) async {
    throw 'Not Implemented';
  }
}
