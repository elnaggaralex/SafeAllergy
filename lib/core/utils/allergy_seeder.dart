import 'package:safe_allergy/services/firestore_service.dart';

class AllergySeeder {
  static final List<Map<String, dynamic>> allergies = [
    // Food Allergies
    {'name': 'Wheat', 'labelKey': 'wheat', 'emoji': '🌾', 'category': 'food', 'bgColor': 0xFFFEF9C3},
    {'name': 'Gluten', 'labelKey': 'celiacGluten', 'emoji': '🍞', 'category': 'food', 'bgColor': 0xFFFDE68A},
    {'name': 'Dairy', 'labelKey': 'milkAllergy', 'emoji': '🥛', 'category': 'food', 'bgColor': 0xFFE0F2FE},
    {'name': 'Eggs', 'labelKey': 'eggAllergy', 'emoji': '🥚', 'category': 'food', 'bgColor': 0xFFF3F4F6},
    {'name': 'Peanuts', 'labelKey': 'peanuts', 'emoji': '🥜', 'category': 'food', 'bgColor': 0xFFFEF3C7},
    {'name': 'Tree Nuts', 'labelKey': 'treeNuts', 'emoji': '🌳', 'category': 'food', 'bgColor': 0xFFDCFCE7},
    {'name': 'Fish', 'labelKey': 'fish', 'emoji': '🐟', 'category': 'food', 'bgColor': 0xFFE0F2FE},
    {'name': 'Shellfish', 'labelKey': 'shellfish', 'emoji': '🦐', 'category': 'food', 'bgColor': 0xFFFFE4E6},
    {'name': 'Soy', 'labelKey': 'soy', 'emoji': '🫘', 'category': 'food', 'bgColor': 0xFFFEE2E2},
    {'name': 'Sesame', 'labelKey': 'sesame', 'emoji': '🥯', 'category': 'food', 'bgColor': 0xFFFEF3C7},
    {'name': 'Mustard', 'labelKey': 'mustard', 'emoji': '🌭', 'category': 'food', 'bgColor': 0xFFFEF9C3},
    {'name': 'Celery', 'labelKey': 'celery', 'emoji': '🥬', 'category': 'food', 'bgColor': 0xFFDCFCE7},
    {'name': 'Lupin', 'labelKey': 'lupin', 'emoji': '🌱', 'category': 'food', 'bgColor': 0xFFDCFCE7},
    {'name': 'Sulfites', 'labelKey': 'sulfites', 'emoji': '🍷', 'category': 'food', 'bgColor': 0xFFFEE2E2},
    // Environmental Allergies
    {'name': 'Dust Mites', 'labelKey': 'dustMites', 'emoji': '🕷️', 'category': 'environmental', 'bgColor': 0xFFF3F4F6},
    {'name': 'Pollen', 'labelKey': 'pollen', 'emoji': '🌼', 'category': 'environmental', 'bgColor': 0xFFFEF9C3},
    {'name': 'Animal Dander', 'labelKey': 'animalDander', 'emoji': '🐈', 'category': 'environmental', 'bgColor': 0xFFFEF3C7},
    {'name': 'Mold', 'labelKey': 'mold', 'emoji': '🍄', 'category': 'environmental', 'bgColor': 0xFFFFE4E6},
  ];

  static Future<void> seed() async {
    final firestore = FirestoreService();
    await firestore.deleteAllAllergies();
    await firestore.seedAllergies(allergies);
  }
}
