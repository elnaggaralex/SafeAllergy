import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class SignupWithEmail implements UseCase<void, SignupParams> {
  final AuthRepository repository;

  SignupWithEmail(this.repository);

  @override
  Future<Either<Failure, void>> call(SignupParams params) async {
    return await repository.signupWithEmail(params.email, params.password, params.name);
  }
}

class SignupParams extends Equatable {
  final String email;
  final String password;
  final String name;

  const SignupParams({required this.email, required this.password, required this.name});

  @override
  List<Object?> get props => [email, password, name];
}
