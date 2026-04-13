import 'package:flutter/foundation.dart';
import 'package:openfoodfacts/openfoodfacts.dart';

class FoodService {
  static Future<Product?> getProduct(String barcode) async {
    final ProductQueryConfiguration configuration = ProductQueryConfiguration(
      barcode,
      language: OpenFoodFactsLanguage.ENGLISH,
      fields: [
        ProductField.NAME,
        ProductField.BRANDS,
        ProductField.IMAGE_FRONT_URL,
        ProductField.NUTRIMENTS,
        ProductField.INGREDIENTS_TEXT,
        ProductField.ALLERGENS,
      ],
      version: ProductQueryVersion.v3,
    );

    try {
      debugPrint('Fetching product for barcode: $barcode...');
      final ProductResultV3 result = await OpenFoodAPIClient.getProductV3(
        configuration,
      );

      debugPrint('OpenFoodFacts API Status: ${result.status}');
      if (result.status == ProductResultV3.statusSuccess) {
        debugPrint('Product found: ${result.product?.productName}');
        return result.product;
      } else {
        debugPrint('Product not found for barcode: $barcode');
        return null;
      }
    } catch (e) {
      debugPrint('Error fetching product for barcode $barcode: $e');
      return null;
    }
  }
}
