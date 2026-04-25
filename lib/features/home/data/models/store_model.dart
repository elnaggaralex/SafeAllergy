import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/store_entity.dart';

class StoreModel extends StoreEntity {
  const StoreModel({
    required super.id,
    required super.title,
    required super.rating,
    super.imageUrl,
    super.addresses,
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
      imageUrl: data?['imageUrl'] as String?,
      addresses: (data?['addresses'] as List?)?.map((e) => e.toString()).toList() ?? 
                (data?['address'] != null ? [data!['address'].toString()] : null),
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
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (addresses != null) 'addresses': addresses,
      if (description != null) 'description': description,
      if (phone != null) 'phone': phone,
      if (socialLinks != null) 'socialLinks': socialLinks,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
    };
  }
}
