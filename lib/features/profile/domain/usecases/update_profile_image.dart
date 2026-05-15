import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/profile_repository.dart';

class UpdateProfileImage implements UseCase<void, String> {
  final ProfileRepository repository;

  UpdateProfileImage(this.repository);

  @override
  Future<Either<Failure, void>> call(String base64Image) async {
    return await repository.updateProfileImage(base64Image);
  }
}
