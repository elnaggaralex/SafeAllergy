import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../services/saved_service.dart';
import '../repositories/saved_repository.dart';

class GetSavedStores implements UseCase<List<SavedStore>, NoParams> {
  final SavedRepository repository;

  GetSavedStores(this.repository);

  @override
  Future<Either<Failure, List<SavedStore>>> call(NoParams params) async {
    return await repository.getSavedStores();
  }
}
