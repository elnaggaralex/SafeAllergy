import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';

class PreferencesService {
  static late SharedPreferences prefs;

  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  static bool get hasSeenOnboarding =>
      prefs.getBool('hasSeenOnboarding') ?? false;
  static set hasSeenOnboarding(bool value) =>
      prefs.setBool('hasSeenOnboarding', value);

  static bool get hasCompletedSetup =>
      prefs.getBool('hasCompletedSetup') ?? false;
  static set hasCompletedSetup(bool value) =>
      prefs.setBool('hasCompletedSetup', value);

  static List<String> get selectedAllergies =>
      prefs.getStringList('selectedAllergies') ?? [];
  static set selectedAllergies(List<String> allergies) =>
      prefs.setStringList('selectedAllergies', allergies);

  static final List<Map<String, dynamic>> allergyData = [
    {'name': 'Dairy', 'emoji': '🥛', 'icon': Icons.water_drop},
    {'name': 'Peanuts', 'emoji': '🥜', 'icon': Icons.eco},
    {'name': 'Gluten', 'emoji': '🌾', 'icon': Icons.grass},
    {'name': 'Shellfish', 'emoji': '🦐', 'icon': Icons.set_meal},
    {'name': 'Eggs', 'emoji': '🥚', 'icon': Icons.egg},
    {'name': 'Soy', 'emoji': '🌱', 'icon': Icons.spa},
    {'name': 'Tree Nuts', 'emoji': '🌰', 'icon': Icons.park},
    {'name': 'Other', 'emoji': '❓', 'icon': Icons.more_horiz},
  ];

  static String getEmojiForAllergy(String name) {
    return allergyData.firstWhere(
          (a) => a['name'] == name,
          orElse: () => {'name': name, 'emoji': '❓'},
        )['emoji']
        as String;
  }
}
