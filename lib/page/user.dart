import 'package:shared_preferences/shared_preferences.dart';

class User {
  static Future<bool?> getsignin() async {
    SharedPreferences prefs = await SharedPreferences.
    getInstance();
    return prefs.getBool("Sign-in"); 
  }

  static Future setsignin(bool signin) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool("Sign-in", signin); 
  }
}

