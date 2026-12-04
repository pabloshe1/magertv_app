import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Dark/light mode; pilihan terakhir disimpan di SharedPreferences.
class ThemeService extends GetxService {
  final themeMode = ThemeMode.system.obs;

  Future<ThemeService> init() async {
    final prefs = await SharedPreferences.getInstance();
    final idx = prefs.getInt('themeMode');
    if (idx != null && idx < ThemeMode.values.length) {
      themeMode.value = ThemeMode.values[idx];
    }
    return this;
  }

  Future<void> setMode(ThemeMode mode) async {
    themeMode.value = mode;
    Get.changeThemeMode(mode);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('themeMode', mode.index);
  }

  void toggle() => setMode(
      themeMode.value == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark);
}
