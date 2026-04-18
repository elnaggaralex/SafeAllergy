import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/menu_item_entity.dart';

class MenuItemModel extends MenuItemEntity {
  const MenuItemModel({
    required super.id,
    required super.name,
    required super.description,
    super.imageUrl,
    super.isSafe = true,
  });

  factory MenuItemModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>?;
    return MenuItemModel(
      id: doc.id,
      name: data?['name'] as String? ?? '',
      description: data?['description'] as String? ?? '',
      imageUrl: data?['imageUrl'] as String?,
      isSafe: data?['isSafe'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'description': description,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'isSafe': isSafe,
    };
  }
}
