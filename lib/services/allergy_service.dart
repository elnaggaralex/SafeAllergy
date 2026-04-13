import 'package:flutter/foundation.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'preferences_service.dart';

class AllergyService {
  static final Map<String, List<String>> _allergyMap = {
    'Dairy': ['en:milk', 'en:dairy', 'fr:lait'],
    'Peanuts': ['en:peanuts', 'fr:arachides'],
    'Gluten': ['en:gluten', 'fr:gluten'],
    'Shellfish': ['en:crustaceans', 'en:molluscs', 'fr:crustaces', 'fr:mollusques'],
    'Eggs': ['en:eggs', 'fr:oeufs'],
    'Soy': ['en:soya', 'fr:soja'],
    'Tree Nuts': ['en:nuts', 'fr:fruits-a-coque'],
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
}
