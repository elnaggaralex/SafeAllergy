import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../services/saved_service.dart';

abstract class SavedRepository {
  Future<Either<Failure, List<SavedStore>>> getSavedStores();
  Future<Either<Failure, List<SavedProduct>>> getSavedProducts();
  Future<Either<Failure, void>> unsaveStore(String title);
  Future<Either<Failure, void>> unsaveProduct(String barcode);
}
