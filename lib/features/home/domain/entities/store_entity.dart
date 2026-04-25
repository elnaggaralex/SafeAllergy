import 'package:equatable/equatable.dart';

class StoreEntity extends Equatable {
  final String id;
  final String title;
  final String rating;
  final String? imageUrl;
  final List<String>? addresses;
  final String? description;
  final String? phone;
  final Map<String, String>? socialLinks;
  final double? latitude;
  final double? longitude;

  const StoreEntity({
    required this.id,
    required this.title,
    required this.rating,
    this.imageUrl,
    this.addresses,
    this.description,
    this.phone,
    this.socialLinks,
    this.latitude,
    this.longitude,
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
        latitude,
        longitude,
      ];
}
