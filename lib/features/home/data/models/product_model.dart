import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/product_entity.dart';

class ProductModel extends ProductEntity {
  const ProductModel({
    required super.id,
    required super.name,
    required super.brand,
    required super.barcode,
    super.imageUrl,
    super.tags = const [],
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
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'brand': brand,
      'barcode': barcode,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'tags': tags,
    };
  }
}
