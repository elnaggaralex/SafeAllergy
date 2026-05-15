import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';

abstract class AuthRepository {
  Future<Either<Failure, void>> loginWithEmail(String email, String password);
  Future<Either<Failure, void>> signupWithEmail(String email, String password, String name);
  Future<Either<Failure, void>> logout();
}
