import '../entities/resource_entity.dart';

abstract class ResourceRepository {
  Stream<List<ResourceEntity>> getResources();
}
