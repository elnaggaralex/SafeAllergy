import 'package:flutter/foundation.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'preferences_service.dart';

class AllergyService {
  static final Map<String, List<String>> _allergyMap = {
    'Dairy': ['en:milk', 'en:dairy', 'fr:lait', 'en:butter', 'en:cheese', 'en:cream', 'en:yogurt'],
    'Peanuts': ['en:peanuts', 'fr:arachides', 'en:peanut'],
    'Gluten': ['en:gluten', 'fr:gluten', 'en:wheat', 'en:barley', 'en:rye', 'en:oats'],
    'Shellfish': ['en:crustaceans', 'en:molluscs', 'fr:crustaces', 'fr:mollusques', 'en:shrimp', 'en:prawns', 'en:crab', 'en:lobster'],
    'Eggs': ['en:eggs', 'fr:oeufs', 'en:egg'],
    'Soy': ['en:soya', 'fr:soja', 'en:soy', 'en:soybeans', 'en:soybean'],
    'Tree Nuts': ['en:nuts', 'fr:fruits-a-coque', 'en:hazelnuts', 'en:hazelnut', 'en:almonds', 'en:almond', 'en:walnuts', 'en:walnut', 'en:cashews', 'en:cashew', 'en:pistachios', 'en:pistachio'],
    'Wheat': ['en:wheat', 'fr:ble'],
    'Fish': ['en:fish', 'fr:poisson', 'en:salmon', 'en:tuna', 'en:cod'],
    'Sesame': ['en:sesame-seeds', 'en:sesame', 'fr:sesame'],
    'Mustard': ['en:mustard', 'fr:moutarde'],
    'Celery': ['en:celery', 'fr:celeri'],
    'Lupin': ['en:lupin', 'fr:lupin'],
    'Sulfites': ['en:sulphur-dioxide-and-sulphites', 'en:sulphites', 'en:sulfites', 'fr:anhydride-sulfureux-et-sulfites'],
  };

  static List<String> getProductAllergens(Product product) {
    try {
      final List<String> tags = [];
      
      // Attempt to access allergens tags safely
      // In some versions of the package, it's product.allergens.ids (Allergens object)
      // In others, it's product.allergensTags (List<String>)
      
      // Let's try the common ones based on the package version
      final dynamic p = product;
      
      if (p.allergens != null) {
        if (p.allergens is List) {
          tags.addAll(List<String>.from(p.allergens));
        } else {
           // Assume it's an Allergens object
           final ids = p.allergens.ids;
           if (ids != null && ids is List) {
             tags.addAll(List<String>.from(ids));
           }
        }
      }
      
      // Check for other common fields
      try {
        if (p.allergensTags != null && p.allergensTags is List) {
          tags.addAll(List<String>.from(p.allergensTags));
        }
      } catch (_) {}

      if (tags.isEmpty) {
        return [];
      }
      
      final List<String> foundAllergens = [];

      for (var allergy in PreferencesService.allergyData) {
        final name = allergy['name'] as String;
        final mapping = _allergyMap[name];
        if (mapping != null) {
          if (tags.any((tag) => mapping.contains(tag.toLowerCase()))) {
            foundAllergens.add(name);
          }
        }
      }
      
      return foundAllergens.toSet().toList(); // Remove duplicates
    } catch (e) {
      debugPrint('Error detecting allergens: $e');
      return [];
    }
  }

  static bool isProductSafe(Product product) {
    final productAllergens = getProductAllergens(product);
    final selectedAllergies = PreferencesService.selectedAllergies;
    
    for (var allergy in productAllergens) {
      if (selectedAllergies.contains(allergy)) {
        return false;
      }
    }
    
    return true;
  }

  static List<String> getFreeFromAllergens(Product product) {
    final productAllergens = getProductAllergens(product);
    final allSupportedAllergens = _allergyMap.keys.toList();
    
    return allSupportedAllergens.where((a) => !productAllergens.contains(a)).toList();
  }
}
