import 'package:openfoodfacts/openfoodfacts.dart';
import '../../../../core/error/exceptions.dart';

abstract class ScannerRemoteDataSource {
  Future<Product> getProductByBarcode(String barcode);
}

class ScannerRemoteDataSourceImpl implements ScannerRemoteDataSource {
  @override
  Future<Product> getProductByBarcode(String barcode) async {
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
      final ProductResultV3 result = await OpenFoodAPIClient.getProductV3(
        configuration,
      );

      if (result.status == ProductResultV3.statusSuccess && result.product != null) {
        return result.product!;
      } else {
        throw ServerException('Product not found');
      }
    } catch (e) {
      final errorMsg = e.toString();
      if (errorMsg.contains('JSON expected') || errorMsg.contains('Unscheduled downtime')) {
        throw ServerException('OPEN_FOOD_FACTS_DOWNTIME');
      }
      throw ServerException(errorMsg);
    }
  }
}
