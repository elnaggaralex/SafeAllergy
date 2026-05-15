import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/saved_repository.dart';

class UnsaveProduct implements UseCase<void, String> {
  final SavedRepository repository;

  UnsaveProduct(this.repository);

  @override
  Future<Either<Failure, void>> call(String barcode) async {
    return await repository.unsaveProduct(barcode);
  }
}
