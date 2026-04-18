import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:safe_allergy/features/home/domain/entities/store_entity.dart';
import 'package:safe_allergy/features/home/domain/usecases/get_stores.dart';
import 'package:safe_allergy/features/home/presentation/blocs/store_bloc.dart';

class MockGetStores extends Mock implements GetStores {}

void main() {
  late StoreBloc bloc;
  late MockGetStores mockGetStores;

  setUp(() {
    mockGetStores = MockGetStores();
    bloc = StoreBloc(getStores: mockGetStores);
  });

  tearDown(() {
    bloc.close();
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

  test('initial state should be StoreInitial', () {
    expect(bloc.state, equals(StoreInitial()));
  });

  blocTest<StoreBloc, StoreState>(
    'should emit [StoreLoading, StoreLoaded] when data is gotten successfully',
    build: () {
      when(() => mockGetStores.execute())
          .thenAnswer((_) => Stream.value(tStores));
      return bloc;
    },
    act: (bloc) => bloc.add(LoadStoresEvent()),
    expect: () => [
      StoreLoading(),
      StoreLoaded(tStores),
    ],
    verify: (_) {
      verify(() => mockGetStores.execute()).called(1);
    },
  );

  blocTest<StoreBloc, StoreState>(
    'should emit [StoreLoading, StoreError] when getting data fails',
    build: () {
      when(() => mockGetStores.execute())
          .thenAnswer((_) => Stream.error('Error fetching data'));
      return bloc;
    },
    act: (bloc) => bloc.add(LoadStoresEvent()),
    expect: () => [
      StoreLoading(),
      const StoreError('Error fetching data'),
    ],
  );
}
