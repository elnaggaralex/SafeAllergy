import 'package:cloud_firestore/cloud_firestore.dart';

class Store {
  final String id;
  final String title;
  final String subtitle;
  final String rating;
  final String reviews;
  final String distance;
  final String? imageUrl;
  final bool isVerified;
  final String? address;

  Store({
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

  factory Store.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Store(
      id: doc.id,
      title: data['title'] ?? '',
      subtitle: data['subtitle'] ?? '',
      rating: data['rating'] ?? '0.0',
      reviews: data['reviews'] ?? '(0 reviews)',
      distance: data['distance'] ?? '0.0 mi',
      imageUrl: data['imageUrl'],
      isVerified: data['isVerified'] ?? true,
      address: data['address'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'subtitle': subtitle,
      'rating': rating,
      'reviews': reviews,
      'distance': distance,
      'imageUrl': imageUrl,
      'isVerified': isVerified,
      'address': address,
    };
  }
}
