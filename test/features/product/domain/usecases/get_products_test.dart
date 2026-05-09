import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:safe_allergy/features/product/domain/entities/product_entity.dart';
import 'package:safe_allergy/features/product/domain/repositories/product_repository.dart';
import 'package:safe_allergy/features/product/domain/usecases/get_products.dart';

class MockProductRepository extends Mock implements ProductRepository {}

void main() {
  late GetProducts usecase;
  late MockProductRepository mockProductRepository;

  setUp(() {
    mockProductRepository = MockProductRepository();
    usecase = GetProducts(mockProductRepository);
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

  test('should get products from the repository', () async {
    // arrange
    when(() => mockProductRepository.getProducts())
        .thenAnswer((_) => Stream.value(tProducts));
    // act
    final result = usecase.execute();
    // assert
    expect(result, emits(tProducts));
    verify(() => mockProductRepository.getProducts()).called(1);
    verifyNoMoreInteractions(mockProductRepository);
  });
}
