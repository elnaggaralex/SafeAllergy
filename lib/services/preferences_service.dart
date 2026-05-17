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
    {'name': 'Dairy', 'labelKey': 'dairy', 'emoji': '🥛', 'icon': Icons.water_drop},
    {'name': 'Peanuts', 'labelKey': 'peanuts', 'emoji': '🥜', 'icon': Icons.eco},
    {'name': 'Gluten', 'labelKey': 'gluten', 'emoji': '🌾', 'icon': Icons.grass},
    {'name': 'Shellfish', 'labelKey': 'shellfish', 'emoji': '🦐', 'icon': Icons.set_meal},
    {'name': 'Eggs', 'labelKey': 'eggs', 'emoji': '🥚', 'icon': Icons.egg},
    {'name': 'Soy', 'labelKey': 'soy', 'emoji': '🌱', 'icon': Icons.spa},
    {'name': 'Tree Nuts', 'labelKey': 'treeNuts', 'emoji': '🌰', 'icon': Icons.park},
    {'name': 'Other', 'labelKey': 'other', 'emoji': '❓', 'icon': Icons.more_horiz},
  ];

  static String getEmojiForAllergy(String name) {
    return allergyData.firstWhere(
          (a) => a['name'] == name,
          orElse: () => {'name': name, 'emoji': '❓'},
        )['emoji']
        as String;
  }

  static String getLabelKeyForAllergy(String name) {
    return allergyData.firstWhere(
          (a) => a['name'] == name,
          orElse: () => {'name': name, 'labelKey': 'other'},
        )['labelKey']
        as String;
  }

  static IconData getIconForAllergy(String name) {
    return allergyData.firstWhere(
          (a) => a['name'] == name,
          orElse: () => {'name': name, 'icon': Icons.more_horiz},
        )['icon']
        as IconData;
  }

  static Future<void> clearAll() async {
    await prefs.remove('hasSeenOnboarding');
    await prefs.remove('hasCompletedSetup');
    await prefs.remove('selectedAllergies');
    await prefs.remove('saved_stores');
    await prefs.remove('saved_products');
  }
}
