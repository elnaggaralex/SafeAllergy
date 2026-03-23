import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/restaurant.dart';
import '../models/product.dart';
import '../models/menu_item.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ── Restaurants ────────────────────────────────────────────────────────────

  Stream<List<Restaurant>> getRestaurants() {
    return _db.collection('restaurants').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => Restaurant.fromFirestore(doc)).toList());
  }

  Future<List<Restaurant>> getRestaurantsOnce() async {
    final snapshot = await _db.collection('restaurants').get();
    return snapshot.docs.map((doc) => Restaurant.fromFirestore(doc)).toList();
  }

  Future<DocumentReference> createRestaurant(Map<String, dynamic> restaurant) async {
    return await _db.collection('restaurants').add(restaurant);
  }

  Future<Restaurant?> getRestaurantByTitle(String title) async {
    final snapshot = await _db
        .collection('restaurants')
        .where('title', isEqualTo: title)
        .limit(1)
        .get();
    if (snapshot.docs.isNotEmpty) {
      return Restaurant.fromFirestore(snapshot.docs.first);
    }
    return null;
  }

  Future<void> seedRestaurants(List<Map<String, dynamic>> restaurants) async {
    final batch = _db.batch();
    for (var r in restaurants) {
      final docRef = _db.collection('restaurants').doc();
      batch.set(docRef, r);
    }
    await batch.commit();
  }

  // ── Menu Items ─────────────────────────────────────────────────────────────

  Stream<List<MenuItem>> getMenuItems(String restaurantId) {
    return _db
        .collection('restaurants')
        .doc(restaurantId)
        .collection('menuItems')
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => MenuItem.fromFirestore(doc)).toList());
  }

  Future<void> seedMenuItems(
      String restaurantId, List<Map<String, dynamic>> items) async {
    final batch = _db.batch();
    for (var item in items) {
      final docRef = _db
          .collection('restaurants')
          .doc(restaurantId)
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
}
