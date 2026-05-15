import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../services/saved_service.dart';
import '../../domain/repositories/saved_repository.dart';

class SavedRepositoryImpl implements SavedRepository {
  @override
  Future<Either<Failure, List<SavedStore>>> getSavedStores() async {
    try {
      final stores = await SavedService.getStores();
      return Right(stores);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<SavedProduct>>> getSavedProducts() async {
    try {
      final products = await SavedService.getProducts();
      return Right(products);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> unsaveStore(String title) async {
    try {
      await SavedService.unsaveStore(title);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> unsaveProduct(String barcode) async {
    try {
      await SavedService.unsaveProduct(barcode);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
