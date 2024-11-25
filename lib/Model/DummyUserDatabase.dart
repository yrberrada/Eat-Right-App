import 'package:hot_dogs/Model/IUserDatabaseAccessor.dart';
import 'package:hot_dogs/Model/UserModel.dart';

class DummyUserDatabase implements IUserDatabaseAccessor {
  var _userList = [
    User('0000', 'Chris', 'chris@ligma.org', '', [ '0000', '0001', '0002', '0003' ]),
    User('0001', 'Eris',  'eris@ligma.org',  '', [ '0000', '0001', '0002', '0003' ]),
    User('0002', 'Iris',  'iris@ligma.org',  '', [ '0000', '0001', '0002', '0003' ]),
    User('0003', 'Alice', 'alice@ligma.org', '', [ '0000', '0001', '0002', '0003' ]),
  ];
  int _curUserId = 4;

  Future<User> createUser(String name, String email) async {
    _userList.add(User(_curUserId.toString(), name, email, '', []));
    _curUserId++;
    return _userList.last;
  }

  Future<void> updateUser(User data) async {
    _userList.removeWhere((user) { return user.id == data.id; } );
    _userList.add(data);
  }

  Future<User> getUser(String id) async {
    return _userList.firstWhere((user) { return user.id == id; } );
  }

  Future<String> getUsername(String id) async {
    User userX = _userList.firstWhere((user) { return user.id == id; } );
    return userX.name;
  }

  Future<String> getProfilePic(String id) async {
    User userX = _userList.firstWhere((user) { return user.id == id; } );
    return userX.profileImageUrl;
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
