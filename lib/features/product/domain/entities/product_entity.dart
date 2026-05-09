import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final String id;
  final String name;
  final String brand;
  final String? imageUrl;
  final String barcode;
  final List<String> tags;
  final String? category;
  final String? description;
  final List<String> freeFrom;
  final String? calories;
  final bool isOrganic;
  final bool isSafe;
  final String? storeId;

  const ProductEntity({
    required this.id,
    required this.name,
    required this.brand,
    this.imageUrl,
    required this.barcode,
    this.tags = const [],
    this.category,
    this.description,
    this.freeFrom = const [],
    this.calories,
    this.isOrganic = false,
    this.isSafe = true,
    this.storeId,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        brand,
        imageUrl,
        barcode,
        tags,
        category,
        description,
        freeFrom,
        calories,
        isOrganic,
        isSafe,
        storeId,
      ];
}
