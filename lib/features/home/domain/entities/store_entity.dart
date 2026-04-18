import 'package:equatable/equatable.dart';

class StoreEntity extends Equatable {
  final String id;
  final String title;
  final String subtitle;
  final String rating;
  final String reviews;
  final String distance;
  final String? imageUrl;
  final bool isVerified;
  final String? address;

  const StoreEntity({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.rating,
    required this.reviews,
    required this.distance,
    this.imageUrl,
    this.isVerified = true,
    this.address,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        subtitle,
        rating,
        reviews,
        distance,
        imageUrl,
        isVerified,
        address,
      ];
}
