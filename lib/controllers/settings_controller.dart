import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:overlay_support/overlay_support.dart'; // 👈 for top notifications

class SettingsController extends GetxController {
  var username = 'Guest'.obs;
  var theme = 'Light'.obs; 
  var language = 'English'.obs;
  var notificationsEnabled = true.obs;

  final List<String> languages = ['English', 'French'];

  @override
  void onInit() {
    super.onInit();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    username.value = prefs.getString('username') ?? 'Guest';
    theme.value = prefs.getString('theme') ?? 'Light';
    language.value = prefs.getString('language') ?? 'English';
    notificationsEnabled.value = prefs.getBool('notifications') ?? true;
  }

  // Show notification only if notifications are enabled
  void _showBanner(String message, {Color? color}) {
    if (notificationsEnabled.value) {
      showSimpleNotification(
        Text(message,
            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        background: color ?? (Get.isDarkMode ? const Color(0xFF333333) : Colors.blue),
        position: NotificationPosition.top,
        duration: const Duration(seconds: 2),
      );
    }
  }

  Future<void> updateUsername(String value) async {
    username.value = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('username', value);

  
    _showBanner("Username updated to $value", color: Colors.green);
  }

  Future<void> updateTheme(bool isDark) async {
    theme.value = isDark ? 'Dark' : 'Light';
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('theme', theme.value);

    
    _showBanner("Theme changed to ${theme.value}", color: Colors.green);
  }

  Future<void> updateLanguage(String value) async {
    language.value = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', value);

    
    _showBanner("Language switched to $value", color: Colors.green);
  }

  Future<void> toggleNotifications(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('notifications', value);
    notificationsEnabled.value = value;

    // show a **notification** when notifications are disabled or enabled
    showSimpleNotification(
      Text(
          value ? "Notifications enabled" : "Notifications disabled",
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
      background: value ? Colors.green : Colors.red,
      position: NotificationPosition.top,
      duration: const Duration(seconds: 2),
    );
  }
}
