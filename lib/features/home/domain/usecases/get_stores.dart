import '../entities/store_entity.dart';
import '../repositories/store_repository.dart';

class GetStores {
  final StoreRepository repository;

  GetStores(this.repository);

  Stream<List<StoreEntity>> execute() {
    return repository.getStores();
  }
}
