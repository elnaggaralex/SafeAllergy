import 'package:dartz/dartz.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/repositories/scanner_repository.dart';
import '../datasources/scanner_remote_data_source.dart';

class ScannerRepositoryImpl implements ScannerRepository {
  final ScannerRemoteDataSource remoteDataSource;

  ScannerRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, Product>> getProductByBarcode(String barcode) async {
    try {
      final remoteProduct = await remoteDataSource.getProductByBarcode(barcode);
      return Right(remoteProduct);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
