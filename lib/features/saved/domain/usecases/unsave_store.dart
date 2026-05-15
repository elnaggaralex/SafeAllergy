import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/saved_repository.dart';

class UnsaveStore implements UseCase<void, String> {
  final SavedRepository repository;

  UnsaveStore(this.repository);

  @override
  Future<Either<Failure, void>> call(String title) async {
    return await repository.unsaveStore(title);
  }
}
