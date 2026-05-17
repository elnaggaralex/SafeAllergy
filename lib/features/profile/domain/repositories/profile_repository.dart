import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/user_entity.dart';

abstract class ProfileRepository {
  Stream<UserEntity?> getProfileStream();
  Future<Either<Failure, void>> updateProfileImage(String base64Image);
  Future<Either<Failure, void>> logout();
  Future<Either<Failure, void>> deleteAccount();
}
