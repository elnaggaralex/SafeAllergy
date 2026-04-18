import '../entities/store_entity.dart';

abstract class StoreRepository {
  Stream<List<StoreEntity>> getStores();
}
