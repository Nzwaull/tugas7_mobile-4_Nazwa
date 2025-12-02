import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProvider extends ChangeNotifier {
  static const String _keyUsername = 'username_key';

  String _username = '';
  String get username => _username;

  UserProvider() {
    _loadUsername();
  }

  void _loadUsername() async {
    final pref = await SharedPreferences.getInstance();
    _username = pref.getString(_keyUsername) ?? '';
    notifyListeners();
  }

  Future<void> setUsername(String name) async {
    _username = name;
    notifyListeners();

    final pref = await SharedPreferences.getInstance();
    pref.setString(_keyUsername, name);
  }
}
