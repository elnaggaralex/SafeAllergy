import 'package:cloud_firestore/cloud_firestore.dart';

class Resource {
  final String id;
  final String title;
  final String description;
  final String? imageUrl;
  final String url;

  Resource({
    required this.id,
    required this.title,
    required this.description,
    this.imageUrl,
    required this.url,
  });

  factory Resource.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>?;
    if (data == null) {
      return Resource(
        id: doc.id,
        title: '',
        description: '',
        url: '',
      );
    }
    return Resource(
      id: doc.id,
      title: data['title'] as String? ?? '',
      description: data['description'] as String? ?? '',
      imageUrl: data['imageUrl'] as String?,
      url: data['url'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'url': url,
    };
  }
}
