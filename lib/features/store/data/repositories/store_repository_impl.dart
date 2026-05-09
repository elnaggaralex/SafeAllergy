import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/store_entity.dart';
import '../../domain/entities/menu_item_entity.dart';
import '../../domain/repositories/store_repository.dart';
import '../models/store_model.dart';
import '../models/menu_item_model.dart';

class StoreRepositoryImpl implements StoreRepository {
  final FirebaseFirestore firestore;

  StoreRepositoryImpl({required this.firestore});

  @override
  Stream<List<StoreEntity>> getStores() {
    return firestore.collection('stores').snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => StoreModel.fromFirestore(doc))
          .toList();
    });
  }

  @override
  Stream<List<MenuItemEntity>> getMenuItems(String storeId) {
    return firestore
        .collection('stores')
        .doc(storeId)
        .collection('menu_items')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => MenuItemModel.fromFirestore(doc))
          .toList();
    });
  }

  @override
  Future<StoreEntity?> getStoreById(String storeId) async {
    final doc = await firestore.collection('stores').doc(storeId).get();
    if (doc.exists) {
      return StoreModel.fromFirestore(doc);
    }
    return null;
  }
}
