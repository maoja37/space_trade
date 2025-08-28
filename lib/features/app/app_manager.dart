import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:space_trade_test/core/injection/injection.dart';

late final SharedPreferences sharedPreferences;

class AppManager {
  static Future<void> initialize() async {
      WidgetsFlutterBinding.ensureInitialized();
    sharedPreferences = await SharedPreferences.getInstance();
    registerDependencies();
  }
}
