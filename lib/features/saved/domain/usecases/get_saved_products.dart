import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../services/saved_service.dart';
import '../repositories/saved_repository.dart';

class GetSavedProducts implements UseCase<List<SavedProduct>, NoParams> {
  final SavedRepository repository;

  GetSavedProducts(this.repository);

  @override
  Future<Either<Failure, List<SavedProduct>>> call(NoParams params) async {
    return await repository.getSavedProducts();
  }
}
