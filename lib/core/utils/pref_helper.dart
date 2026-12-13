import 'package:shared_preferences/shared_preferences.dart';

class PrefHelper {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<void> saveToken(String token) async {
    await _prefs.setString('tokenKey', token);
  }

  static String? getToken() {
    return _prefs.getString('tokenKey');
  }

  static Future<void> removeToken() async {
    await _prefs.remove('tokenKey');
  }

  static Future<void> clearData() async {
    await _prefs.clear();
  }
}
