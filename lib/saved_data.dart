import 'package:shared_preferences/shared_preferences.dart';

class SavedData {
  static SharedPreferences? _preferences;

  // Initialize the SharedPreferences instance
  static Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  // Save user ID on device
  static Future<void> saveUserId(String id) async {
    // Using ?. to ensure we don't crash if init() wasn't called
    await _preferences?.setString("userId", id);
  }

  // Get the user Id
  static String getUserId() {
    // Returns the ID, or an empty string if null
    return _preferences?.getString("userId") ?? "";
  }
  // save user name
  static Future<void> saveUserName(String name)async{
    await _preferences?.setString("name", name);
  }
  // get the user name
  static String getUserName() {
    // Returns the ID, or an empty string if null
    return _preferences?.getString("name") ?? "";
  }
  static Future<void> saveUserEmail(String email)async{
    await _preferences?.setString("email", email);
  }
  // get the user name
  static String getUserEmail() {
    // Returns the ID, or an empty string if null
    return _preferences?.getString("email") ?? "";
  }

  // Clear data (useful for logout)
  //static Future<void> clearData() async {
    //await _preferences?.clear();
  //}
}