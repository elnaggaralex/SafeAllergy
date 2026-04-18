import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/resource_entity.dart';

class ResourceModel extends ResourceEntity {
  const ResourceModel({
    required super.id,
    required super.title,
    required super.description,
    required super.url,
    super.imageUrl,
    super.type,
  });

  factory ResourceModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>?;
    return ResourceModel(
      id: doc.id,
      title: data?['title'] as String? ?? '',
      description: data?['description'] as String? ?? '',
      imageUrl: data?['imageUrl'] as String?,
      url: data?['url'] as String? ?? '',
      type: data?['type'] as String?,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'description': description,
      'url': url,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (type != null) 'type': type,
    };
  }
}
