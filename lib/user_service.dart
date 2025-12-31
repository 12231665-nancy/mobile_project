class UserService {
  static final UserService _instance = UserService._internal();
  factory UserService() => _instance;
  UserService._internal();

  int? id;
  String? username;
  String? email;

  void setUser(Map<String, dynamic> user) {
    id = user['id'];
    username = user['username'];
    email = user['email'];
  }

  void clear() {
    id = null;
    username = null;
    email = null;
  }
}
