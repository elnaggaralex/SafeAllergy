import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:safe_allergy/features/product/domain/entities/product_entity.dart';
import 'package:safe_allergy/features/product/domain/usecases/get_products.dart';
import 'package:safe_allergy/features/product/presentation/blocs/product_bloc.dart';

class MockGetProducts extends Mock implements GetProducts {}

void main() {
  late ProductBloc bloc;
  late MockGetProducts mockGetProducts;

  setUp(() {
    mockGetProducts = MockGetProducts();
    bloc = ProductBloc(getProducts: mockGetProducts);
  });

  tearDown(() {
    bloc.close();
  });

  const tProducts = [
    ProductEntity(
      id: '1',
      name: 'Product 1',
      brand: 'Brand 1',
      barcode: '123456',
      tags: ['tag1'],
    ),
  ];

  test('initial state should be ProductInitial', () {
    expect(bloc.state, equals(ProductInitial()));
  });

  blocTest<ProductBloc, ProductState>(
    'should emit [ProductLoading, ProductLoaded] when data is gotten successfully',
    build: () {
      when(() => mockGetProducts.execute())
          .thenAnswer((_) => Stream.value(tProducts));
      return bloc;
    },
    act: (bloc) => bloc.add(LoadProductsEvent()),
    expect: () => [
      ProductLoading(),
      ProductLoaded(tProducts),
    ],
    verify: (_) {
      verify(() => mockGetProducts.execute()).called(1);
    },
  );

  blocTest<ProductBloc, ProductState>(
    'should emit [ProductLoading, ProductError] when getting data fails',
    build: () {
      when(() => mockGetProducts.execute())
          .thenAnswer((_) => Stream.error('Error fetching data'));
      return bloc;
    },
    act: (bloc) => bloc.add(LoadProductsEvent()),
    expect: () => [
      ProductLoading(),
      const ProductError('Error fetching data'),
    ],
  );
}
