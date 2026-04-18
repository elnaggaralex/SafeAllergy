import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/resource_entity.dart';
import '../../domain/repositories/resource_repository.dart';
import '../models/resource_model.dart';

class ResourceRepositoryImpl implements ResourceRepository {
  final FirebaseFirestore firestore;

  ResourceRepositoryImpl({required this.firestore});

  @override
  Stream<List<ResourceEntity>> getResources() {
    return firestore.collection('resources').snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => ResourceModel.fromFirestore(doc))
          .toList();
    });
  }
}
