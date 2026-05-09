import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:openfoodfacts/openfoodfacts.dart' as off;
import 'package:safe_allergy/services/allergy_service.dart';
import '../../domain/entities/product_entity.dart';

class ProductModel extends ProductEntity {
  const ProductModel({
    required super.id,
    required super.name,
    required super.brand,
    required super.barcode,
    super.imageUrl,
    super.tags = const [],
    super.category,
    super.description,
    super.freeFrom = const [],
    super.calories,
    super.isOrganic = false,
    super.isSafe = true,
    super.storeId,
  });

  factory ProductModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>?;
    return ProductModel(
      id: doc.id,
      name: data?['name'] as String? ?? '',
      brand: data?['brand'] as String? ?? '',
      barcode: data?['barcode'] as String? ?? '',
      imageUrl: data?['imageUrl'] as String?,
      tags: List<String>.from(data?['tags'] ?? []),
      category: data?['category'] as String?,
      description: data?['description'] as String?,
      freeFrom: List<String>.from(data?['freeFrom'] ?? []),
      calories: data?['calories'] as String?,
      isOrganic: data?['isOrganic'] as bool? ?? false,
      isSafe: data?['isSafe'] as bool? ?? true,
      storeId: data?['storeId'] as String?,
    );
  }

  factory ProductModel.fromOpenFoodFacts(off.Product product) {
    return ProductModel(
      id: product.barcode ?? '',
      name: product.productName ?? 'Unknown Product',
      brand: product.brands ?? 'Unknown Brand',
      barcode: product.barcode ?? '',
      imageUrl: product.imageFrontUrl,
      tags: product.allergens?.names ?? [],
      category: product.categories,
      description: product.ingredientsText,
      calories: product.nutriments
          ?.getValue(off.Nutrient.energyKCal, off.PerSize.oneHundredGrams)
          ?.toInt()
          .toString(),
      isSafe: AllergyService.isProductSafe(product),
      freeFrom: AllergyService.getFreeFromAllergens(product),
      isOrganic: product.labels?.contains('organic') ?? false,
      storeId: null,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'brand': brand,
      'barcode': barcode,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'tags': tags,
      if (category != null) 'category': category,
      if (description != null) 'description': description,
      'freeFrom': freeFrom,
      if (calories != null) 'calories': calories,
      'isOrganic': isOrganic,
      'isSafe': isSafe,
      if (storeId != null) 'storeId': storeId,
    };
  }
}
