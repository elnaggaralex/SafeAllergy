import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:safe_allergy/features/home/domain/entities/resource_entity.dart';
import 'package:safe_allergy/features/home/domain/usecases/get_resources.dart';
import 'package:safe_allergy/features/home/presentation/blocs/resource_bloc.dart';

class MockGetResources extends Mock implements GetResources {}

void main() {
  late ResourceBloc bloc;
  late MockGetResources mockGetResources;

  setUp(() {
    mockGetResources = MockGetResources();
    bloc = ResourceBloc(getResources: mockGetResources);
  });

  tearDown(() {
    bloc.close();
  });

  const tResources = [
    ResourceEntity(
      id: '1',
      title: 'Title 1',
      description: 'Desc 1',
      url: 'url1',
    ),
  ];

  test('initial state should be ResourceInitial', () {
    expect(bloc.state, equals(ResourceInitial()));
  });

  blocTest<ResourceBloc, ResourceState>(
    'should emit [ResourceLoading, ResourceLoaded] when data is gotten successfully',
    build: () {
      when(() => mockGetResources.execute())
          .thenAnswer((_) => Stream.value(tResources));
      return bloc;
    },
    act: (bloc) => bloc.add(LoadResourcesEvent()),
    expect: () => [
      ResourceLoading(),
      ResourceLoaded(tResources),
    ],
    verify: (_) {
      verify(() => mockGetResources.execute()).called(1);
    },
  );

  blocTest<ResourceBloc, ResourceState>(
    'should emit [ResourceLoading, ResourceError] when getting data fails',
    build: () {
      when(() => mockGetResources.execute())
          .thenAnswer((_) => Stream.error('Error fetching data'));
      return bloc;
    },
    act: (bloc) => bloc.add(LoadResourcesEvent()),
    expect: () => [
      ResourceLoading(),
      const ResourceError('Error fetching data'),
    ],
  );
}
