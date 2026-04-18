import '../entities/resource_entity.dart';
import '../repositories/resource_repository.dart';

class GetResources {
  final ResourceRepository repository;

  GetResources(this.repository);

  Stream<List<ResourceEntity>> execute() {
    return repository.getResources();
  }
}
