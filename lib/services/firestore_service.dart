import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/restaurant.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<List<Restaurant>> getRestaurants() {
    return _db.collection('restaurants').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => Restaurant.fromFirestore(doc)).toList());
  }

  Future<List<Restaurant>> getRestaurantsOnce() async {
    final snapshot = await _db.collection('restaurants').get();
    return snapshot.docs.map((doc) => Restaurant.fromFirestore(doc)).toList();
  }

  // Seeding method (Internal use or for initial setup)
  Future<void> seedRestaurants(List<Map<String, dynamic>> restaurants) async {
    final batch = _db.batch();
    for (var r in restaurants) {
      final docRef = _db.collection('restaurants').doc();
      batch.set(docRef, r);
    }
    await batch.commit();
  }
}
