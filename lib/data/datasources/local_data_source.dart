import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

abstract class LocalDataSource {
  Future<bool> saveString(String key, String value);
  Future<String?> getString(String key);
  Future<bool> saveBool(String key, bool value);
  Future<bool?> getBool(String key);
  Future<bool> saveInt(String key, int value);
  Future<int?> getInt(String key);
  Future<bool> remove(String key);
  Future<bool> clear();
}

class LocalDataSourceImpl implements LocalDataSource {
  final SharedPreferences sharedPreferences;

  LocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<bool> saveString(String key, String value) async {
    return await sharedPreferences.setString(key, value);
  }

  @override
  Future<String?> getString(String key) async {
    return sharedPreferences.getString(key);
  }

  @override
  Future<bool> saveBool(String key, bool value) async {
    return await sharedPreferences.setBool(key, value);
  }

  @override
  Future<bool?> getBool(String key) async {
    return sharedPreferences.getBool(key);
  }

  @override
  Future<bool> saveInt(String key, int value) async {
    return await sharedPreferences.setInt(key, value);
  }

  @override
  Future<int?> getInt(String key) async {
    return sharedPreferences.getInt(key);
  }

  @override
  Future<bool> remove(String key) async {
    return await sharedPreferences.remove(key);
  }

  @override
  Future<bool> clear() async {
    return await sharedPreferences.clear();
  }

  // Additional methods for complex data types
  Future<bool> saveMap(String key, Map<String, dynamic> value) async {
    final jsonString = jsonEncode(value);
    return await saveString(key, jsonString);
  }

  Future<Map<String, dynamic>?> getMap(String key) async {
    final jsonString = await getString(key);
    if (jsonString != null) {
      return jsonDecode(jsonString) as Map<String, dynamic>;
    }
    return null;
  }

  Future<bool> saveList(String key, List<dynamic> value) async {
    final jsonString = jsonEncode(value);
    return await saveString(key, jsonString);
  }

  Future<List<dynamic>?> getList(String key) async {
    final jsonString = await getString(key);
    if (jsonString != null) {
      return jsonDecode(jsonString) as List<dynamic>;
    }
    return null;
  }
}
