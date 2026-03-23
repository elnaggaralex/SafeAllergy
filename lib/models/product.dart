import 'package:cloud_firestore/cloud_firestore.dart';

class Product {
  final String id;
  final String name;
  final String brand;
  final String? imageUrl;
  final String barcode;
  final List<String> tags;

  Product({
    required this.id,
    required this.name,
    required this.brand,
    this.imageUrl,
    required this.barcode,
    this.tags = const [],
  });

  factory Product.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Product(
      id: doc.id,
      name: data['name'] ?? '',
      brand: data['brand'] ?? '',
      imageUrl: data['imageUrl'],
      barcode: data['barcode'] ?? '',
      tags: List<String>.from(data['tags'] ?? []),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'brand': brand,
      'imageUrl': imageUrl,
      'barcode': barcode,
      'tags': tags,
    };
  }
}
