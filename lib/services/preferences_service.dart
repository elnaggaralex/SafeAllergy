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
    // Food Allergies
    {'name': 'Wheat', 'labelKey': 'wheat', 'emoji': '🌾', 'category': 'food', 'bgColor': 0xFFFEF9C3, 'icon': Icons.grass},
    {'name': 'Gluten', 'labelKey': 'celiacGluten', 'emoji': '🍞', 'category': 'food', 'bgColor': 0xFFFDE68A, 'icon': Icons.bakery_dining},
    {'name': 'Dairy', 'labelKey': 'milkAllergy', 'emoji': '🥛', 'category': 'food', 'bgColor': 0xFFE0F2FE, 'icon': Icons.water_drop},
    {'name': 'Eggs', 'labelKey': 'eggAllergy', 'emoji': '🥚', 'category': 'food', 'bgColor': 0xFFF3F4F6, 'icon': Icons.egg},
    {'name': 'Peanuts', 'labelKey': 'peanuts', 'emoji': '🥜', 'category': 'food', 'bgColor': 0xFFFEF3C7, 'icon': Icons.eco},
    {'name': 'Tree Nuts', 'labelKey': 'treeNuts', 'emoji': '🌳', 'category': 'food', 'bgColor': 0xFFDCFCE7, 'icon': Icons.park},
    {'name': 'Fish', 'labelKey': 'fish', 'emoji': '🐟', 'category': 'food', 'bgColor': 0xFFE0F2FE, 'icon': Icons.set_meal},
    {'name': 'Shellfish', 'labelKey': 'shellfish', 'emoji': '🦐', 'category': 'food', 'bgColor': 0xFFFFE4E6, 'icon': Icons.set_meal},
    {'name': 'Soy', 'labelKey': 'soy', 'emoji': '🫘', 'category': 'food', 'bgColor': 0xFFFEE2E2, 'icon': Icons.spa},
    {'name': 'Sesame', 'labelKey': 'sesame', 'emoji': '🥯', 'category': 'food', 'bgColor': 0xFFFEF3C7, 'icon': Icons.circle},
    {'name': 'Mustard', 'labelKey': 'mustard', 'emoji': '🌭', 'category': 'food', 'bgColor': 0xFFFEF9C3, 'icon': Icons.soup_kitchen},
    {'name': 'Celery', 'labelKey': 'celery', 'emoji': '🥬', 'category': 'food', 'bgColor': 0xFFDCFCE7, 'icon': Icons.grass},
    {'name': 'Lupin', 'labelKey': 'lupin', 'emoji': '🌱', 'category': 'food', 'bgColor': 0xFFDCFCE7, 'icon': Icons.spa},
    {'name': 'Sulfites', 'labelKey': 'sulfites', 'emoji': '🍷', 'category': 'food', 'bgColor': 0xFFFEE2E2, 'icon': Icons.wine_bar},
    // Environmental Allergies
    {'name': 'Dust Mites', 'labelKey': 'dustMites', 'emoji': '🕷️', 'category': 'environmental', 'bgColor': 0xFFF3F4F6, 'icon': Icons.bug_report},
    {'name': 'Pollen', 'labelKey': 'pollen', 'emoji': '🌼', 'category': 'environmental', 'bgColor': 0xFFFEF9C3, 'icon': Icons.local_florist},
    {'name': 'Animal Dander', 'labelKey': 'animalDander', 'emoji': '🐈', 'category': 'environmental', 'bgColor': 0xFFFEF3C7, 'icon': Icons.pets},
    {'name': 'Mold', 'labelKey': 'mold', 'emoji': '🍄', 'category': 'environmental', 'bgColor': 0xFFFFE4E6, 'icon': Icons.warning},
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
