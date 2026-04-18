import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/store_entity.dart';
import '../../domain/repositories/store_repository.dart';
import '../models/store_model.dart';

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
}
