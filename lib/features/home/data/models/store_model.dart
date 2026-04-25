import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/store_entity.dart';

class StoreModel extends StoreEntity {
  const StoreModel({
    required super.id,
    required super.title,
    required super.rating,
    required super.distance,
    super.imageUrl,
    super.isVerified = true,
    super.address,
    super.description,
    super.phone,
    super.socialLinks,
    super.latitude,
    super.longitude,
  });

  factory StoreModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>?;
    return StoreModel(
      id: doc.id,
      title: data?['title'] as String? ?? '',
      rating: data?['rating'] as String? ?? '0.0',
      distance: data?['distance'] as String? ?? '0.0 mi',
      imageUrl: data?['imageUrl'] as String?,
      isVerified: data?['isVerified'] as bool? ?? true,
      address: data?['address'] as String?,
      description: data?['description'] as String?,
      phone: data?['phone'] as String?,
      socialLinks: (data?['socialLinks'] as Map?)?.map(
        (key, value) => MapEntry(key.toString(), value.toString()),
      ),
      latitude: (data?['latitude'] as num?)?.toDouble(),
      longitude: (data?['longitude'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'rating': rating,
      'distance': distance,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'isVerified': isVerified,
      if (address != null) 'address': address,
      if (description != null) 'description': description,
      if (phone != null) 'phone': phone,
      if (socialLinks != null) 'socialLinks': socialLinks,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
    };
  }
}
