import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static const _keyLastCity = "last_city";
  static const _keyHistory = "search_history";

  // Save last searched city
  static Future<void> saveLastCity(String city) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyLastCity, city);
    await addToHistory(city);
  }

  static Future<String?> getLastCity() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyLastCity);
  }

  // --- Search History ---
  static Future<void> addToHistory(String city) async {
    final prefs = await SharedPreferences.getInstance();
    final history = prefs.getStringList(_keyHistory) ?? [];
    if (!history.contains(city)) {
      history.insert(0, city); // newest first
      if (history.length > 5) history.removeLast(); // keep last 5
      await prefs.setStringList(_keyHistory, history);
    }
  }

  static Future<List<String>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_keyHistory) ?? [];
  }
}
