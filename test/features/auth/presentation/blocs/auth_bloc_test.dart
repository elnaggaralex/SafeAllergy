import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:safe_allergy/core/error/failures.dart';
import 'package:safe_allergy/features/auth/domain/usecases/login_with_email.dart';
import 'package:safe_allergy/features/auth/domain/usecases/signup_with_email.dart';
import 'package:safe_allergy/features/auth/presentation/blocs/auth_bloc.dart';
import 'package:safe_allergy/features/auth/presentation/blocs/auth_event.dart';
import 'package:safe_allergy/features/auth/presentation/blocs/auth_state.dart';

class MockLoginWithEmail extends Mock implements LoginWithEmail {}
class MockSignupWithEmail extends Mock implements SignupWithEmail {}

void main() {
  late AuthBloc authBloc;
  late MockLoginWithEmail mockLoginWithEmail;
  late MockSignupWithEmail mockSignupWithEmail;

  setUp(() {
    mockLoginWithEmail = MockLoginWithEmail();
    mockSignupWithEmail = MockSignupWithEmail();
    authBloc = AuthBloc(
      loginWithEmail: mockLoginWithEmail,
      signupWithEmail: mockSignupWithEmail,
    );
  });

  tearDown(() {
    authBloc.close();
  });

  setUpAll(() {
    registerFallbackValue(const LoginParams(email: '', password: ''));
    registerFallbackValue(const SignupParams(email: '', password: '', name: ''));
  });

  const tEmail = 'test@example.com';
  const tPassword = 'password123';
  const tName = 'Test User';

  test('initial state should be AuthInitial', () {
    expect(authBloc.state, equals(AuthInitial()));
  });

  group('LoginRequestedEvent', () {
    blocTest<AuthBloc, AuthState>(
      'emits [AuthLoading, AuthAuthenticated] when login is successful',
      build: () {
        when(() => mockLoginWithEmail(any()))
            .thenAnswer((_) async => const Right(null));
        return authBloc;
      },
      act: (bloc) => bloc.add(const LoginRequestedEvent(email: tEmail, password: tPassword)),
      expect: () => [
        AuthLoading(),
        AuthAuthenticated(),
      ],
      verify: (_) {
        verify(() => mockLoginWithEmail(const LoginParams(email: tEmail, password: tPassword))).called(1);
      },
    );

    blocTest<AuthBloc, AuthState>(
      'emits [AuthLoading, AuthError] when login fails',
      build: () {
        when(() => mockLoginWithEmail(any()))
            .thenAnswer((_) async => const Left(ServerFailure('invalid-password')));
        return authBloc;
      },
      act: (bloc) => bloc.add(const LoginRequestedEvent(email: tEmail, password: tPassword)),
      expect: () => [
        AuthLoading(),
        const AuthError('invalid-password'),
      ],
    );
  });

  group('SignupRequestedEvent', () {
    blocTest<AuthBloc, AuthState>(
      'emits [AuthLoading, AuthAuthenticated] when signup is successful',
      build: () {
        when(() => mockSignupWithEmail(any()))
            .thenAnswer((_) async => const Right(null));
        return authBloc;
      },
      act: (bloc) => bloc.add(const SignupRequestedEvent(email: tEmail, password: tPassword, name: tName)),
      expect: () => [
        AuthLoading(),
        AuthAuthenticated(),
      ],
      verify: (_) {
        verify(() => mockSignupWithEmail(const SignupParams(email: tEmail, password: tPassword, name: tName))).called(1);
      },
    );
  });
}
