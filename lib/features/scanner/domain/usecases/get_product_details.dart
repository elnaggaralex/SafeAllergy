import 'package:dartz/dartz.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/scanner_repository.dart';

class GetProductDetails implements UseCase<Product, String> {
  final ScannerRepository repository;

  GetProductDetails(this.repository);

  @override
  Future<Either<Failure, Product>> call(String barcode) async {
    return await repository.getProductByBarcode(barcode);
  }
}
