import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:safe_allergy/features/profile/domain/entities/user_entity.dart';
import 'package:safe_allergy/features/profile/domain/usecases/get_profile_stream.dart';
import 'package:safe_allergy/features/profile/domain/usecases/logout.dart';
import 'package:safe_allergy/features/profile/domain/usecases/update_profile_image.dart';
import 'package:safe_allergy/features/profile/domain/usecases/delete_account.dart';
import 'package:safe_allergy/features/profile/presentation/blocs/profile_bloc.dart';
import 'package:safe_allergy/features/profile/presentation/blocs/profile_event.dart';
import 'package:safe_allergy/features/profile/presentation/blocs/profile_state.dart';
import 'package:safe_allergy/core/usecases/usecase.dart';

class MockGetProfileStream extends Mock implements GetProfileStream {}
class MockUpdateProfileImage extends Mock implements UpdateProfileImage {}
class MockLogout extends Mock implements Logout {}
class MockDeleteAccount extends Mock implements DeleteAccount {}

void main() {
  late ProfileBloc profileBloc;
  late MockGetProfileStream mockGetProfileStream;
  late MockUpdateProfileImage mockUpdateProfileImage;
  late MockLogout mockLogout;
  late MockDeleteAccount mockDeleteAccount;

  setUp(() {
    mockGetProfileStream = MockGetProfileStream();
    mockUpdateProfileImage = MockUpdateProfileImage();
    mockLogout = MockLogout();
    mockDeleteAccount = MockDeleteAccount();
    profileBloc = ProfileBloc(
      getProfileStream: mockGetProfileStream,
      updateProfileImage: mockUpdateProfileImage,
      logout: mockLogout,
      deleteAccount: mockDeleteAccount,
    );
  });

  tearDown(() {
    profileBloc.close();
  });

  setUpAll(() {
    registerFallbackValue(NoParams());
  });

  final tUser = UserEntity(
    uid: '123',
    email: 'test@example.com',
    displayName: 'Test User',
    isAnonymous: false,
  );

  group('WatchProfileEvent', () {
    blocTest<ProfileBloc, ProfileState>(
      'emits [ProfileLoaded] when stream emits user',
      build: () {
        when(() => mockGetProfileStream())
            .thenAnswer((_) => Stream.value(tUser));
        return profileBloc;
      },
      act: (bloc) => bloc.add(WatchProfileEvent()),
      expect: () => [
        ProfileLoaded(tUser),
      ],
    );
  });

  group('LogoutEvent', () {
    blocTest<ProfileBloc, ProfileState>(
      'emits [ProfileLoggedOut] when logout is successful',
      build: () {
        when(() => mockLogout(any()))
            .thenAnswer((_) async => const Right(null));
        return profileBloc;
      },
      act: (bloc) => bloc.add(LogoutEvent()),
      expect: () => [
        ProfileLoading(),
        ProfileLoggedOut(),
      ],
    );
  });

  group('DeleteAccountEvent', () {
    blocTest<ProfileBloc, ProfileState>(
      'emits [ProfileLoggedOut] when deleteAccount is successful',
      build: () {
        when(() => mockDeleteAccount(any()))
            .thenAnswer((_) async => const Right(null));
        return profileBloc;
      },
      act: (bloc) => bloc.add(DeleteAccountEvent()),
      expect: () => [
        ProfileLoading(),
        ProfileLoggedOut(),
      ],
    );
  });
}
