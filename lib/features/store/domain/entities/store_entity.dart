import 'package:equatable/equatable.dart';

class StoreAddressEntity extends Equatable {
  final String description;
  final double latitude;
  final double longitude;

  const StoreAddressEntity({
    required this.description,
    required this.latitude,
    required this.longitude,
  });

  @override
  List<Object?> get props => [description, latitude, longitude];
}


class StoreEntity extends Equatable {
  final String id;
  final String title;
  final String rating;
  final String? imageUrl;
  final List<StoreAddressEntity>? addresses;
  final String? description;
  final String? phone;
  final Map<String, String>? socialLinks;

  const StoreEntity({
    required this.id,
    required this.title,
    required this.rating,
    this.imageUrl,
    this.addresses,
    this.description,
    this.phone,
    this.socialLinks,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        rating,
        imageUrl,
        addresses,
        description,
        phone,
        socialLinks,
      ];
}
