import 'package:dartz/dartz.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import '../../../../core/error/failures.dart';

abstract class ScannerRepository {
  Future<Either<Failure, Product>> getProductByBarcode(String barcode);
}
