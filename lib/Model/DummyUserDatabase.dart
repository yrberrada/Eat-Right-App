import 'package:hot_dogs/Model/IUserDatabaseAccessor.dart';
import 'package:hot_dogs/Model/UserModel.dart';

class DummyUserDatabase implements IUserDatabaseAccessor {
  var _userList = [
    User(id: '0000', type: UserType.Email, name: 'Chris', email: 'chris@ligma.org', profileImageUrl: '', favoriteRecipeIds: [ '0000', '0001', '0002', '0003' ]),
    User(id: '0001', type: UserType.Email, name: 'Eris',  email: 'eris@ligma.org',  profileImageUrl: '', favoriteRecipeIds: [ '0000', '0001', '0002', '0003' ]),
    User(id: '0002', type: UserType.Email, name: 'Iris',  email: 'iris@ligma.org',  profileImageUrl: '', favoriteRecipeIds: [ '0000', '0001', '0002', '0003' ]),
    User(id: '0003', type: UserType.Email, name: 'Alice', email: 'alice@ligma.org', profileImageUrl: '', favoriteRecipeIds: [ '0000', '0001', '0002', '0003' ]),
  ];
  int _curUserId = 4;

  Future<User> createUser(String name, String email) async {
    _userList.add(User(id: _curUserId.toString(), type: UserType.Email, name: name, email: email, profileImageUrl: '', favoriteRecipeIds: []));
    _curUserId++;
    return _userList.last;
  }

  Future<void> updateUser(User data) async {
    _userList.removeWhere((user) { return user.id == data.id; } );
    _userList.add(data);
  }

  Future<User> getCurrentUser() async {
    return _userList[0];
  }

  Future<User> getUser(String id) async {
    return _userList.firstWhere((user) { return user.id == id; } );
  }

  Future<String> getUsername(String id) async {
    User userX = _userList.firstWhere((user) { return user.id == id; } );
    return userX.name;
  }

  Future<List<User>> searchUserByName(String name) async {
    var users = <User>[];
    for(var user in _userList) {
      if(user.name.contains(name)) {
        users.add(user);
      }
    }
    return users;
  }
}
