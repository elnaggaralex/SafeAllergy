import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:safe_allergy/features/profile/domain/entities/user_entity.dart';
import 'package:safe_allergy/features/profile/domain/repositories/profile_repository.dart';
import 'package:safe_allergy/features/profile/domain/usecases/get_profile_stream.dart';

class MockProfileRepository extends Mock implements ProfileRepository {}

void main() {
  late GetProfileStream usecase;
  late MockProfileRepository mockProfileRepository;

  setUp(() {
    mockProfileRepository = MockProfileRepository();
    usecase = GetProfileStream(mockProfileRepository);
  });

  final tUser = UserEntity(
    uid: '123',
    email: 'test@example.com',
    displayName: 'Test User',
    isAnonymous: false,
  );

  test('should get stream of user from repository', () async {
    // arrange
    when(() => mockProfileRepository.getProfileStream())
        .thenAnswer((_) => Stream.value(tUser));

    // act
    final result = usecase();

    // assert
    expect(result, emits(tUser));
    verify(() => mockProfileRepository.getProfileStream()).called(1);
    verifyNoMoreInteractions(mockProfileRepository);
  });
}
