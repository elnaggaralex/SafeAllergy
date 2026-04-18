import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:safe_allergy/features/home/domain/entities/store_entity.dart';
import 'package:safe_allergy/features/home/domain/repositories/store_repository.dart';
import 'package:safe_allergy/features/home/domain/usecases/get_stores.dart';

class MockStoreRepository extends Mock implements StoreRepository {}

void main() {
  late GetStores usecase;
  late MockStoreRepository mockStoreRepository;

  setUp(() {
    mockStoreRepository = MockStoreRepository();
    usecase = GetStores(mockStoreRepository);
  });

  const tStores = [
    StoreEntity(
      id: '1',
      title: 'Store 1',
      subtitle: 'Sub 1',
      rating: '4.5',
      reviews: '10 reviews',
      distance: '1.0 km',
      isVerified: true,
    ),
  ];

  test('should get stores from the repository', () async {
    // arrange
    when(() => mockStoreRepository.getStores())
        .thenAnswer((_) => Stream.value(tStores));
    // act
    final result = usecase.execute();
    // assert
    expect(result, emits(tStores));
    verify(() => mockStoreRepository.getStores()).called(1);
    verifyNoMoreInteractions(mockStoreRepository);
  });
}
