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
  });

  factory StoreModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>?;
    return StoreModel(
      id: doc.id,
      title: data?['title'] as String? ?? '',
      rating: data?['rating'] as String? ?? '0.0',
      imageUrl: data?['imageUrl'] as String?,
      addresses: _parseAddresses(data),
      description: data?['description'] as String?,
      phone: data?['phone'] as String?,
      socialLinks: (data?['socialLinks'] as Map?)?.map(
        (key, value) => MapEntry(key.toString(), value.toString()),
      ),
    );
  }

  static List<StoreAddressEntity>? _parseAddresses(Map<String, dynamic>? data) {
    if (data == null) return null;
    
    // Check if it's a list of objects (the new format)
    if (data['addresses'] is List) {
      final list = data['addresses'] as List;
      if (list.isNotEmpty && list.first is Map) {
        return list.map((e) {
          final map = e as Map<String, dynamic>;
          return StoreAddressEntity(
            description: map['description'] as String? ?? '',
            latitude: (map['latitude'] as num?)?.toDouble() ?? 0.0,
            longitude: (map['longitude'] as num?)?.toDouble() ?? 0.0,
          );
        }).toList();
      } else if (list.isNotEmpty && list.first is String) {
        // Fallback for old list of strings format
        return list.map((e) {
          return StoreAddressEntity(
            description: e.toString(),
            latitude: (data['latitude'] as num?)?.toDouble() ?? 0.0,
            longitude: (data['longitude'] as num?)?.toDouble() ?? 0.0,
          );
        }).toList();
      }
    }
    
    // Fallback for very old single address format
    if (data['address'] != null) {
      return [
        StoreAddressEntity(
          description: data['address'].toString(),
          latitude: (data['latitude'] as num?)?.toDouble() ?? 0.0,
          longitude: (data['longitude'] as num?)?.toDouble() ?? 0.0,
        )
      ];
    }

    return null;
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'rating': rating,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (addresses != null) 'addresses': addresses?.map((a) => {
        'description': a.description,
        'latitude': a.latitude,
        'longitude': a.longitude,
      }).toList(),
      if (description != null) 'description': description,
      if (phone != null) 'phone': phone,
      if (socialLinks != null) 'socialLinks': socialLinks,
    };
  }
}
