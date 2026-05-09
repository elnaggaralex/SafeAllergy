import 'package:dartz/dartz.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import '../../../../core/error/failures.dart';

abstract class AllergyRepository {
  List<String> getSelectedAllergies();
  Future<Either<Failure, void>> setSelectedAllergies(List<String> allergies);
  List<String> getProductAllergens(Product product);
  bool isProductSafe(Product product);
  List<String> getFreeFromAllergens(Product product);
}
