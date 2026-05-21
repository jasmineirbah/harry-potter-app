import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static Future<bool> login(
      String username,
      String password,
      ) async {

    if (username == 'admin' && password == '123') {
      final pref = await SharedPreferences.getInstance();

      await pref.setBool('isLogin', true);
      await pref.setString('username', username);

      return true;
    }

    return false;
  }

  static Future logout() async {
    final pref = await SharedPreferences.getInstance();

    await pref.clear();
  }

  static Future<bool> isLogin() async {
    final pref = await SharedPreferences.getInstance();

    return pref.getBool('isLogin') ?? false;
  }
}