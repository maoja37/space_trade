import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:space_trade_test/core/app_storage/app_storage_key.dart';
import 'package:space_trade_test/features/app/app_manager.dart';
import 'package:space_trade_test/features/auth/data/models/login_model.dart';

@lazySingleton
class AppStorage {
  SharedPreferences get _prefs => sharedPreferences;

    Future<bool> saveToken(String value) async => await setString(AppStorageKey.token.value, value);

  String get token => getString(AppStorageKey.token.value) ?? '';

    Future<bool> saveCustomerUserData(UserModel customer) async {
    return await _prefs.setString(
      AppStorageKey.userDetails.value,
      jsonEncode(
        customer.toJson(),
      ),
    );
  }

  UserModel? getCustomerUserData() {
    final jsonData = _prefs.getString(AppStorageKey.userDetails.value);
    if (jsonData != null) {
      return UserModel.fromJson(
        jsonDecode(jsonData) as Map<String, dynamic>,
      );
    }
    return null;
  }

  /// set a local value to store
  Future<bool> setString(String key, String value) {
    return _prefs.setString(key, value);
  }

  Future<bool> setBool(String key, bool value) {
    return _prefs.setBool(key, value);
  }

  Future<bool> setInt(String key, int value) {
    return _prefs.setInt(key, value);
  }

  // get a local value for storage
  String? getString(String key) {
    return _prefs.getString(key);
  }

  int? getInt(String key) {
    return _prefs.getInt(key);
  }

  bool getBool(String key) {
    return _prefs.getBool(key) ?? false;
  }
}
