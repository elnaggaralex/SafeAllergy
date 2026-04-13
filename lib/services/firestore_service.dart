import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/store.dart';
import '../models/product.dart';
import '../models/menu_item.dart';
import '../models/resource.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ── Stores ────────────────────────────────────────────────────────────

  Stream<List<Store>> getStores() {
    return _db.collection('stores').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => Store.fromFirestore(doc)).toList());
  }

  Future<List<Store>> getStoresOnce() async {
    final snapshot = await _db.collection('stores').get();
    return snapshot.docs.map((doc) => Store.fromFirestore(doc)).toList();
  }

  Future<DocumentReference> createStore(Map<String, dynamic> store) async {
    return await _db.collection('stores').add(store);
  }

  Future<Store?> getStoreByTitle(String title) async {
    final snapshot = await _db
        .collection('stores')
        .where('title', isEqualTo: title)
        .limit(1)
        .get();
    if (snapshot.docs.isNotEmpty) {
      return Store.fromFirestore(snapshot.docs.first);
    }
    return null;
  }

  Future<void> seedStores(List<Map<String, dynamic>> stores) async {
    final batch = _db.batch();
    for (var r in stores) {
      final docRef = _db.collection('stores').doc();
      batch.set(docRef, r);
    }
    await batch.commit();
  }

  // ── Menu Items ─────────────────────────────────────────────────────────────

  Stream<List<MenuItem>> getMenuItems(String storeId) {
    return _db
        .collection('stores')
        .doc(storeId)
        .collection('menuItems')
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => MenuItem.fromFirestore(doc)).toList());
  }

  Future<void> seedMenuItems(
      String storeId, List<Map<String, dynamic>> items) async {
    final batch = _db.batch();
    for (var item in items) {
      final docRef = _db
          .collection('stores')
          .doc(storeId)
          .collection('menuItems')
          .doc();
      batch.set(docRef, item);
    }
    await batch.commit();
  }

  // ── Products ───────────────────────────────────────────────────────────────

  Stream<List<Product>> getProducts() {
    return _db.collection('products').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => Product.fromFirestore(doc)).toList());
  }

  Future<List<Product>> getProductsOnce() async {
    final snapshot = await _db.collection('products').get();
    return snapshot.docs.map((doc) => Product.fromFirestore(doc)).toList();
  }

  Future<void> seedProducts(List<Map<String, dynamic>> products) async {
    final batch = _db.batch();
    for (var p in products) {
      final docRef = _db.collection('products').doc();
      batch.set(docRef, p);
    }
    await batch.commit();
  }

  // ── Resources ──────────────────────────────────────────────────────────────

  Stream<List<Resource>> getResources() {
    return _db.collection('resources').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => Resource.fromFirestore(doc)).toList());
  }

  Future<void> seedResources(List<Map<String, dynamic>> resources) async {
    final batch = _db.batch();
    for (var r in resources) {
      final docRef = _db.collection('resources').doc();
      batch.set(docRef, r);
    }
    await batch.commit();
  }
}
