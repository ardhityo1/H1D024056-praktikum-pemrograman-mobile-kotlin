import 'package:shared_preferences/shared_preferences.dart';

class UserInfo {
  static const String _tokenKey = 'token';
  static const String _userIDKey = 'userID';

  Future<void> setToken(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, value);
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  Future<void> setUserID(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_userIDKey, value);
  }

  Future<int?> getUserID() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_userIDKey);
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    await prefs.remove(_userIDKey);
  }
}
