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
      print('Fetching product for barcode: $barcode...');
      final ProductResultV3 result = await OpenFoodAPIClient.getProductV3(
        configuration,
      );

      print('OpenFoodFacts API Status: ${result.status}');
      if (result.status == ProductResultV3.statusSuccess) {
        print('Product found: ${result.product?.productName}');
        return result.product;
      } else {
        print('Product not found for barcode: $barcode');
        return null;
      }
    } catch (e) {
      print('Error fetching product for barcode $barcode: $e');
      return null;
    }
  }
}
