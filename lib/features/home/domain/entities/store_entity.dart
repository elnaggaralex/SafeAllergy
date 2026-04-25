import 'package:equatable/equatable.dart';

class StoreEntity extends Equatable {
  final String id;
  final String title;
  final String rating;
  final String distance;
  final String? imageUrl;
  final bool isVerified;
  final String? address;
  final String? description;
  final String? phone;
  final Map<String, String>? socialLinks;
  final double? latitude;
  final double? longitude;

  const StoreEntity({
    required this.id,
    required this.title,
    required this.rating,
    required this.distance,
    this.imageUrl,
    this.isVerified = true,
    this.address,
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
        distance,
        imageUrl,
        isVerified,
        address,
        description,
        phone,
        socialLinks,
        latitude,
        longitude,
      ];
}
