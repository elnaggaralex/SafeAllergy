import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:safe_allergy/features/home/data/models/resource_model.dart';
import 'package:safe_allergy/features/store/data/models/store_model.dart';
import 'package:safe_allergy/features/product/data/models/product_model.dart';
import 'package:safe_allergy/features/store/data/models/menu_item_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ── Stores ────────────────────────────────────────────────────────────

  Stream<List<StoreModel>> getStores() {
    return _db.collection('stores').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => StoreModel.fromFirestore(doc)).toList());
  }

  Future<List<StoreModel>> getStoresOnce() async {
    final snapshot = await _db.collection('stores').get();
    return snapshot.docs.map((doc) => StoreModel.fromFirestore(doc)).toList();
  }

  Future<DocumentReference> createStore(Map<String, dynamic> store) async {
    return await _db.collection('stores').add(store);
  }

  Future<StoreModel?> getStoreByTitle(String title) async {
    final snapshot = await _db
        .collection('stores')
        .where('title', isEqualTo: title)
        .limit(1)
        .get();
    if (snapshot.docs.isNotEmpty) {
      return StoreModel.fromFirestore(snapshot.docs.first);
    }
    return null;
  }

  Future<StoreModel?> getStoreById(String id) async {
    final doc = await _db.collection('stores').doc(id).get();
    if (doc.exists) {
      return StoreModel.fromFirestore(doc);
    }
    return null;
  }

  Future<void> seedStores(List<Map<String, dynamic>> stores) async {
    final batch = _db.batch();
    for (var r in stores) {
      final id = r['id'] as String?;
      final docRef = id != null 
          ? _db.collection('stores').doc(id) 
          : _db.collection('stores').doc();
      
      // Remove id from data before saving to firestore if you don't want it inside the doc
      final data = Map<String, dynamic>.from(r)..remove('id');
      batch.set(docRef, data);
    }
    await batch.commit();
  }

  Future<void> deleteAllStores() async {
    final snapshot = await _db.collection('stores').get();
    final batch = _db.batch();
    for (var doc in snapshot.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
  }

  // ── Menu Items ─────────────────────────────────────────────────────────────

  Stream<List<MenuItemModel>> getMenuItems(String storeId) {
    return _db
        .collection('stores')
        .doc(storeId)
        .collection('menuItems')
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => MenuItemModel.fromFirestore(doc)).toList());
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

  Stream<List<ProductModel>> getProducts() {
    return _db.collection('products').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => ProductModel.fromFirestore(doc)).toList());
  }

  Future<List<ProductModel>> getProductsOnce() async {
    final snapshot = await _db.collection('products').get();
    return snapshot.docs.map((doc) => ProductModel.fromFirestore(doc)).toList();
  }

  Future<void> seedProducts(List<Map<String, dynamic>> products) async {
    final batch = _db.batch();
    for (var p in products) {
      final id = p['id'] as String?;
      final docRef = id != null 
          ? _db.collection('products').doc(id) 
          : _db.collection('products').doc();
      
      final data = Map<String, dynamic>.from(p)..remove('id');
      batch.set(docRef, data);
    }
    await batch.commit();
  }

  Future<void> deleteAllProducts() async {
    final snapshot = await _db.collection('products').get();
    final batch = _db.batch();
    for (var doc in snapshot.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
  }


  // ── Resources ──────────────────────────────────────────────────────────────

  Stream<List<ResourceModel>> getResources() {
    return _db.collection('resources').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => ResourceModel.fromFirestore(doc)).toList());
  }

  Future<void> seedResources(List<Map<String, dynamic>> resources) async {
    final batch = _db.batch();
    for (var r in resources) {
      final docRef = _db.collection('resources').doc();
      batch.set(docRef, r);
    }
    await batch.commit();
  }

  Future<void> deleteAllResources() async {
    final snapshot = await _db.collection('resources').get();
    final batch = _db.batch();
    for (var doc in snapshot.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
  }

  // ── Users ─────────────────────────────────────────────────────────────────

  Future<void> updateUserProfileImage(String uid, String photoUrl) async {
    await _db.collection('users').doc(uid).set({
      'photoUrl': photoUrl,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  // ── Allergies ─────────────────────────────────────────────────────────────

  Future<void> seedAllergies(List<Map<String, dynamic>> allergies) async {
    final batch = _db.batch();
    for (var a in allergies) {
      final id = a['name'].toString().toLowerCase().replaceAll(' ', '_');
      final docRef = _db.collection('allergies').doc(id);
      batch.set(docRef, a);
    }
    await batch.commit();
  }

  Future<void> deleteAllAllergies() async {
    final snapshot = await _db.collection('allergies').get();
    final batch = _db.batch();
    for (var doc in snapshot.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
  }
}
