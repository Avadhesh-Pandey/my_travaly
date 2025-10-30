import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

// Define the User model/map structure you want to save
// NOTE: For better performance/type safety with complex objects,
// consider using a package like Hive. SharedPreferences is best for simple data.

class LocalStorageService {
  // 1. Singleton instance to ensure only one SharedPreferences object exists
  static late SharedPreferences _prefs;

  // 2. Private constructor
  LocalStorageService._();
  static final LocalStorageService instance = LocalStorageService._();

  // 3. Initialization method (must be called once, typically in main())
  static Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // --- Utility Keys ---
  static const String _userKey = 'user_details';
  static const String _isLoggedInKey = 'is_logged_in';

  // --- 4. User Details Methods (Saving a Map/JSON Object) ---

  /// Saves the user details map (e.g., {'id': 1, 'name': 'Alice'}) by encoding it to a string.
  Future<void> saveUser(Map<String, dynamic> userDetails) async {
    final userJson = json.encode(userDetails);
    await _prefs.setString(_userKey, userJson);
  }

  /// Retrieves and decodes the user details from a JSON string back into a Map.
  Map<String, dynamic>? getUser() {
    final userJson = _prefs.getString(_userKey);
    if (userJson == null) {
      return null;
    }
    return json.decode(userJson) as Map<String, dynamic>;
  }

  // --- 5. Simple Preference Methods ---

  /// Sets the login status.
  Future<void> setLoggedIn(bool isLoggedIn) async {
    await _prefs.setBool(_isLoggedInKey, isLoggedIn);
  }

  /// Gets the login status, defaulting to false if not found.
  bool get isLoggedIn => _prefs.getBool(_isLoggedInKey) ?? false;


  // --- 6. Helper Methods ---

  /// Clears all saved data.
  Future<void> clearAll() async {
    await _prefs.clear();
  }

  /// Removes a specific key.
  Future<void> removeKey(String key) async {
    await _prefs.remove(key);
  }
}