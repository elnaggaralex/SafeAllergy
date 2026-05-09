import '../entities/store_entity.dart';
import '../entities/menu_item_entity.dart';

abstract class StoreRepository {
  Stream<List<StoreEntity>> getStores();
  Stream<List<MenuItemEntity>> getMenuItems(String storeId);
  Future<StoreEntity?> getStoreById(String storeId);
}
