import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/store_entity.dart';

class StoreModel extends StoreEntity {
  const StoreModel({
    required super.id,
    required super.title,
    required super.subtitle,
    required super.rating,
    required super.reviews,
    required super.distance,
    super.imageUrl,
    super.isVerified = true,
    super.address,
  });

  factory StoreModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>?;
    return StoreModel(
      id: doc.id,
      title: data?['title'] as String? ?? '',
      subtitle: data?['subtitle'] as String? ?? '',
      rating: data?['rating'] as String? ?? '0.0',
      reviews: data?['reviews'] as String? ?? '(0 reviews)',
      distance: data?['distance'] as String? ?? '0.0 mi',
      imageUrl: data?['imageUrl'] as String?,
      isVerified: data?['isVerified'] as bool? ?? true,
      address: data?['address'] as String?,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'subtitle': subtitle,
      'rating': rating,
      'reviews': reviews,
      'distance': distance,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'isVerified': isVerified,
      if (address != null) 'address': address,
    };
  }
}
