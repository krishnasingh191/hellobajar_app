import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:hellobajar/core/constants/storage_keys.dart';
import 'package:hellobajar/data/models/user_model.dart';

class StorageService {
  Future<void> init() async {
    // No-op: keeping for symmetry and future extensions.
    await SharedPreferences.getInstance();
  }

  Future<void> saveTokens(String access, String refresh) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(StorageKeys.accessToken, access);
    await prefs.setString(StorageKeys.refreshToken, refresh);
  }

  Future<String?> getAccessToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(StorageKeys.accessToken);
  }

  Future<String?> getRefreshToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(StorageKeys.refreshToken);
  }

  Future<void> saveUser(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(StorageKeys.userData, jsonEncode(user.toJson()));
  }

  Future<UserModel?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(StorageKeys.userData);
    if (jsonStr == null) return null;
    final decoded = jsonDecode(jsonStr);
    return UserModel.fromJson(Map<String, dynamic>.from(decoded as Map));
  }

  Future<bool> isLoggedIn() async {
    final token = await getAccessToken();
    return token != null && token.isNotEmpty;
  }

  Future<void> clearTokens() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(StorageKeys.accessToken);
    await prefs.remove(StorageKeys.refreshToken);
    await prefs.remove(StorageKeys.userData);
  }
}


