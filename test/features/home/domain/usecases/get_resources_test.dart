import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:safe_allergy/features/home/domain/entities/resource_entity.dart';
import 'package:safe_allergy/features/home/domain/repositories/resource_repository.dart';
import 'package:safe_allergy/features/home/domain/usecases/get_resources.dart';

class MockResourceRepository extends Mock implements ResourceRepository {}

void main() {
  late GetResources usecase;
  late MockResourceRepository mockRepository;

  setUp(() {
    mockRepository = MockResourceRepository();
    usecase = GetResources(mockRepository);
  });

  const tResources = [
    ResourceEntity(
      id: '1',
      title: 'Title 1',
      description: 'Desc 1',
      url: 'url1',
    ),
    ResourceEntity(
      id: '2',
      title: 'Title 2',
      description: 'Desc 2',
      url: 'url2',
    ),
  ];

  test('should get resources from the repository', () async {
    // arrange
    when(() => mockRepository.getResources())
        .thenAnswer((_) => Stream.value(tResources));

    // act
    final result = usecase.execute();

    // assert
    expect(result, emits(tResources));
    verify(() => mockRepository.getResources()).called(1);
    verifyNoMoreInteractions(mockRepository);
  });
}
