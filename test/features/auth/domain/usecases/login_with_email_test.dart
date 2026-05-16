import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:safe_allergy/core/error/failures.dart';
import 'package:safe_allergy/features/auth/domain/repositories/auth_repository.dart';
import 'package:safe_allergy/features/auth/domain/usecases/login_with_email.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late LoginWithEmail usecase;
  late MockAuthRepository mockAuthRepository;

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    usecase = LoginWithEmail(mockAuthRepository);
  });

  const tEmail = 'test@example.com';
  const tPassword = 'password123';
  const tParams = LoginParams(email: tEmail, password: tPassword);

  test('should login user via repository', () async {
    // arrange
    when(() => mockAuthRepository.loginWithEmail(any(), any()))
        .thenAnswer((_) async => const Right(null));

    // act
    final result = await usecase(tParams);

    // assert
    expect(result, const Right(null));
    verify(() => mockAuthRepository.loginWithEmail(tEmail, tPassword)).called(1);
    verifyNoMoreInteractions(mockAuthRepository);
  });

  test('should return ServerFailure when repository fails', () async {
    // arrange
    when(() => mockAuthRepository.loginWithEmail(any(), any()))
        .thenAnswer((_) async => const Left(ServerFailure('error')));

    // act
    final result = await usecase(tParams);

    // assert
    expect(result, const Left(ServerFailure('error')));
    verify(() => mockAuthRepository.loginWithEmail(tEmail, tPassword)).called(1);
    verifyNoMoreInteractions(mockAuthRepository);
  });
}
