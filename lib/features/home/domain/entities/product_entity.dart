import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final String id;
  final String name;
  final String brand;
  final String? imageUrl;
  final String barcode;
  final List<String> tags;

  const ProductEntity({
    required this.id,
    required this.name,
    required this.brand,
    this.imageUrl,
    required this.barcode,
    this.tags = const [],
  });

  @override
  List<Object?> get props => [id, name, brand, imageUrl, barcode, tags];
}
