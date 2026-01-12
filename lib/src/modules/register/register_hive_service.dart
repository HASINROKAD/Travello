import 'package:hive/hive.dart';

class RegisterHiveService {
  final Box userBox = Hive.box('userBox');

  // save register data
  void saveUser({
    required String name,
    required String mobile,
    required String email,
    required String password,
  }) {
    userBox.put('name', name);
    userBox.put('mobile', mobile);
    userBox.put('email', email);
    userBox.put('password', password);
  }

  //Get Stored values
  String get name => userBox.get('name', defaultValue: 'defaultName');
  String get email => userBox.get('email', defaultValue: 'defaultEmail');
  String get mobile => userBox.get('mobile', defaultValue: 'defaultmobile');
  String get password =>
      userBox.get('password', defaultValue: 'defaultPassword');

  Future<void> clearUser() async {
    await userBox.clear();
  }
}
