import '../entities/user_entity.dart';
import '../repositories/profile_repository.dart';

class GetProfileStream {
  final ProfileRepository repository;

  GetProfileStream(this.repository);

  Stream<UserEntity?> call() {
    return repository.getProfileStream();
  }
}
